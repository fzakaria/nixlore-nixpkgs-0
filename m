From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/test-driver: make `get_tty_text` handle CP437 chars correctly
Date: Wed, 12 Aug 2026 09:29:02 +0000
Message-ID: <551804.patch.43ce7b204949@nixpkgs.nixlore.dev>
In-Reply-To: <551804@nixpkgs.nixlore.dev>
References: <551804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551804/commits/43ce7b2049494e97b298d5c81644db69b77dd231
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous implementation would send `/dev/vcs<n>` bytes into `fold`, where
`vcs` devices would produce font-dependent glyph indices.
While this worked fine for the most part, `fold` could be confused by
VGA text mode characters and shift the line cutoff incorrectly.

The side effect of this shifting is that the result returned by
`get_tty_text` would have `\n` added inbetween words that should not be
split, which in turn could break `wait_until_tty_matches` because the
string you were expecting suddenly had a newline in it.

Consuming text from `/dev/vcsu<n>` instead leaves us with predictable
UTF-32 output.
---
 .../lib/test-driver/src/test_driver/machine/__init__.py  | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index b215b0f02b00..775ca4da6c70 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -943,10 +943,11 @@ class QemuMachine(BaseMachine):
         """
         Get the output printed to a given TTY.
         """
-        status, output = self.execute(
-            f"fold -w$(stty -F /dev/tty{tty} size | awk '{{print $2}}') /dev/vcs{tty}"
-        )
-        return output
+        _, size = self.execute(f"stty -F /dev/tty{tty} size")
+        cols = int(size.split()[1])
+        _, b64 = self.execute(f"base64 -w0 /dev/vcsu{tty}")
+        text = base64.b64decode(b64).decode("utf-32-le")
+        return "\n".join(text[i : i + cols] for i in range(0, len(text), cols))
 
     def wait_until_tty_matches(
         self, tty: str, regexp: str, timeout: Duration = dt.timedelta(minutes=15)
