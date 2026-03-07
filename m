From: "helgereneurholm" <helge@urholm.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.application-insights: relax isodate dependency
Date: Sat, 07 Mar 2026 07:45:20 +0000
Message-ID: <497478.patch.5dd7b708dc7f@nixpkgs.nixlore.dev>
In-Reply-To: <497478@nixpkgs.nixlore.dev>
References: <497478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497478/commits/5dd7b708dc7fd7aa29fc58aedd5aac35beda6e01
X-GitHub-Login: helgeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The application-insights extension requires isodate~=0.6.0 but nixpkgs
now has isodate 0.7.2 since commit ed08189.

All upstream versions (0.1.x through 2.0.0b1) have this constraint,
so relaxing the dependency check is the correct fix.

Similar fix was applied for pysolcast in commit fd08a22.

Fixes #497475

Co-Authored-By: Claude Opus 4.5 <noreply@anthropic.com>
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index e8c083fb45c1..47271101f418 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -73,6 +73,7 @@
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/application_insights-${version}-py2.py3-none-any.whl";
     hash = "sha256-4akS+zbaKxFrs0x0uKP/xX28WyK5KLduOkgZaBYeANM=";
     description = "Support for managing Application Insights components and querying metrics, events, and logs from such components";
+    pythonRelaxDeps = [ "isodate" ];
     propagatedBuildInputs = with python3Packages; [ isodate ];
     meta.maintainers = with lib.maintainers; [ andreasvoss ];
   };
