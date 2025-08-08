From: "Stephen Stubbs" <stubbsstephen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] supabase-cli: add subPackages, removed unnecessary command
Date: Fri, 08 Aug 2025 00:26:02 +0000
Message-ID: <431891.patch.88eec9981ffa@nixpkgs.nixlore.dev>
In-Reply-To: <431891@nixpkgs.nixlore.dev>
References: <431891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431891/commits/88eec9981ffad0192e29341d7d579af8cf485c9f
X-GitHub-Login: stephenstubbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supabase-cli/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/supabase-cli/package.nix b/pkgs/by-name/su/supabase-cli/package.nix
index fa8cff0944f3..28c8762b45ac 100644
--- a/pkgs/by-name/su/supabase-cli/package.nix
+++ b/pkgs/by-name/su/supabase-cli/package.nix
@@ -27,12 +27,13 @@ buildGoModule rec {
     "-X=github.com/supabase/cli/internal/utils.Version=${version}"
   ];
 
+  subPackages = [ "." ];
+
   doCheck = false; # tests are trying to connect to localhost
 
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
-    rm $out/bin/{docs,listdep}
     mv $out/bin/{cli,supabase}
 
     installShellCompletion --cmd supabase \
