From: "Max S" <150921823+maxschipper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vicinae: fix systemd service executable path
Date: Fri, 30 Jan 2026 13:25:15 +0000
Message-ID: <485323.patch.fc541ff8f862@nixpkgs.nixlore.dev>
In-Reply-To: <485323@nixpkgs.nixlore.dev>
References: <485323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485323/commits/fc541ff8f862cbbbcd238e7a03a250f4e8d20677
X-GitHub-Login: maxschipper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vicinae/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 388442b0b329..2402abf35606 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -99,7 +99,8 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     substituteInPlace $out/share/systemd/user/vicinae.service \
-      --replace-fail "/bin/kill" "${lib.getExe' coreutils "kill"}"
+      --replace-fail "/bin/kill" "${lib.getExe' coreutils "kill"}"\
+      --replace-fail "ExecStart=vicinae" "ExecStart=$out/bin/vicinae"
   '';
 
   passthru.updateScript = ./update.sh;
