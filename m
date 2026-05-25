From: "Lisa Scheers" <lisa@scheers.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.django-lasuite: mark as linux-only
Date: Mon, 25 May 2026 09:50:04 +0000
Message-ID: <523937.patch.04d79457adc7@nixpkgs.nixlore.dev>
In-Reply-To: <523937@nixpkgs.nixlore.dev>
References: <523937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523937/commits/04d79457adc7a45249eb5f85d976b0d846ba33af
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

La Suite applications are not supported on Darwin, and the package tests require live-server behavior that is only expected to work on Linux in nixpkgs.

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/development/python-modules/django-lasuite/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/django-lasuite/default.nix b/pkgs/development/python-modules/django-lasuite/default.nix
index 6df392cf2864..87cac29392f6 100644
--- a/pkgs/development/python-modules/django-lasuite/default.nix
+++ b/pkgs/development/python-modules/django-lasuite/default.nix
@@ -82,5 +82,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/suitenumerique/django-lasuite/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ soyouzpanda ];
+    platforms = lib.platforms.linux;
   };
 }
