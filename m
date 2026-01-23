From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/40] maubot: expand pythonPath bash array for structuredAttrs
Date: Fri, 23 Jan 2026 13:39:09 +0000
Message-ID: <483072.patch.9b8cbc9cf66a@nixpkgs.nixlore.dev>
In-Reply-To: <483072@nixpkgs.nixlore.dev>
References: <483072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483072/commits/9b8cbc9cf66a6ec8cb3a08805e59d9d8b7883b32
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/maubot/wrapper.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/maubot/wrapper.nix b/pkgs/development/python-modules/maubot/wrapper.nix
index db2823e17eaa..c41d485d53ce 100644
--- a/pkgs/development/python-modules/maubot/wrapper.nix
+++ b/pkgs/development/python-modules/maubot/wrapper.nix
@@ -58,7 +58,9 @@ let
         mkdir -p $out/bin
         cp $unwrapped/bin/.mbc-wrapped $out/bin/mbc
         cp $unwrapped/bin/.maubot-wrapped $out/bin/maubot
-        wrapPythonProgramsIn "$out/bin" "${lib.optionalString (baseConfig != null) "$out "}$pythonPath"
+        wrapPythonProgramsIn "$out/bin" "${
+          lib.optionalString (baseConfig != null) "$out "
+        }''${pythonPath[*]}"
       '';
 
       passthru = {
