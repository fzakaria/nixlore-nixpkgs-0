From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-cpufreq: fix another path from /opt to /var/run
Date: Mon, 27 Apr 2026 22:42:37 +0000
Message-ID: <514240.patch.bf844708c106@nixpkgs.nixlore.dev>
In-Reply-To: <514240@nixpkgs.nixlore.dev>
References: <514240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514240/commits/bf844708c1062e6fcf4b9bd0dd257b6f1fa04351
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-cpufreq/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/au/auto-cpufreq/package.nix b/pkgs/by-name/au/auto-cpufreq/package.nix
index 7dd1eecaa8d9..d973a2995a45 100644
--- a/pkgs/by-name/au/auto-cpufreq/package.nix
+++ b/pkgs/by-name/au/auto-cpufreq/package.nix
@@ -38,6 +38,8 @@ python3Packages.buildPythonPackage rec {
   postPatch = ''
     substituteInPlace auto_cpufreq/core.py \
       --replace-fail "/opt/auto-cpufreq/override.pickle" "/var/run/override.pickle"
+    substituteInPlace auto_cpufreq/core.py \
+      --replace-fail "/opt/auto-cpufreq/turbo-override.pickle" "/var/run/turbo-override.pickle"
     substituteInPlace scripts/org.auto-cpufreq.pkexec.policy \
       --replace-fail "/opt/auto-cpufreq/venv/bin/auto-cpufreq" "$out/bin/auto-cpufreq"
     substituteInPlace auto_cpufreq/gui/app.py auto_cpufreq/gui/objects.py \
