From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termshark: prefer dumpcap from PATH to fix using security wrapper
Date: Sun, 01 Feb 2026 14:40:53 +0000
Message-ID: <485947.patch.c65d0b4ffe4f@nixpkgs.nixlore.dev>
In-Reply-To: <485947@nixpkgs.nixlore.dev>
References: <485947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485947/commits/c65d0b4ffe4f3241b7bc04f546564925b23e5cf5
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prepending wireshark-cli to the PATH means it will get used instead of
one already in the PATH. This is bad since, in most cases, `dumpcap`
needs a `security.wrappers` definition (e.g. from `programs.wireshark`),
but this would not use that. Change to suffix so that the
security-wrapped dumpcap will be used instead.

See https://github.com/NixOS/nixpkgs/issues/322121.
---
 pkgs/by-name/te/termshark/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/termshark/package.nix b/pkgs/by-name/te/termshark/package.nix
index 3e14bd7b83eb..ff7341d5732f 100644
--- a/pkgs/by-name/te/termshark/package.nix
+++ b/pkgs/by-name/te/termshark/package.nix
@@ -25,7 +25,7 @@ buildGoModule rec {
   doCheck = false;
 
   postFixup = ''
-    wrapProgram $out/bin/termshark --prefix PATH : ${lib.makeBinPath [ wireshark-cli ]}
+    wrapProgram $out/bin/termshark --suffix PATH : ${lib.makeBinPath [ wireshark-cli ]}
   '';
 
   ldflags = [
