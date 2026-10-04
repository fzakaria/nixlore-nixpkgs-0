From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paseo: include server export for daemon startup
Date: Sun, 04 Oct 2026 19:52:50 +0000
Message-ID: <570256.patch.f86f53bb4843@nixpkgs.nixlore.dev>
In-Reply-To: <570256@nixpkgs.nixlore.dev>
References: <570256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570256/commits/f86f53bb4843f4c6e2d7d22ca5b3da41737944f4
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI Codex GPT-6.1 Sol
---
 pkgs/by-name/pa/paseo/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index f2106405197a..6635283d5efe 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -71,6 +71,10 @@ buildNpmPackage (finalAttrs: {
       cp -a "$path" "$out/lib/paseo/$path"
     done < daemon-files.txt
 
+    # The CLI resolves this export to locate the supervisor without loading it.
+    cp packages/server/dist/server/server/exports.js \
+      $out/lib/paseo/packages/server/dist/server/server/
+
     nodePty=packages/server/node_modules/node-pty
     mkdir -p "$out/lib/paseo/$nodePty/build"
     cp -a "$nodePty/build/Release" "$out/lib/paseo/$nodePty/build/"
