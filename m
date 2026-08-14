From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchcvs: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:31:12 +0000
Message-ID: <552768.patch.b6872f48b98e@nixpkgs.nixlore.dev>
In-Reply-To: <552768@nixpkgs.nixlore.dev>
References: <552768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552768/commits/b6872f48b98e4a1d80f241ec10223b42e1caa514
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchcvs/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchcvs/default.nix b/pkgs/build-support/fetchcvs/default.nix
index b7cd5ffb878b..973847bdeefc 100644
--- a/pkgs/build-support/fetchcvs/default.nix
+++ b/pkgs/build-support/fetchcvs/default.nix
@@ -29,6 +29,9 @@ lib.makeOverridable (
         openssh
       ];
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
       inherit outputHash outputHashAlgo;
       outputHashMode = "recursive";
 
