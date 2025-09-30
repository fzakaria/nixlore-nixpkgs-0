From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] perlPackages.NetSMTPSSL: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:42 +0000
Message-ID: <447520.patch.6e8abb58e2d9@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/6e8abb58e2d9724f86a04ca806a9e99f33d15331
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 14a176e0eb0f..d80eff922271 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25985,6 +25985,8 @@ with self;
       hash = "sha256-eynEWt0Z09UIS3Ufe6iajkBHmkRs4hz9nMdB5VgzKgA=";
     };
     propagatedBuildInputs = [ IOSocketSSL ];
+    # TODO: fix PATH needed for dependencies
+    doCheck = !stdenv.buildPlatform.isCygwin;
     meta = {
       description = "SSL support for Net::SMTP";
       license = with lib.licenses; [
