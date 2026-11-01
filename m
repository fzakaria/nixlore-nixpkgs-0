From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixosTests/mautrix: make Telegram failure checks deterministic
Date: Sun, 01 Nov 2026 14:10:14 +0000
Message-ID: <581772.patch.cdfcaaf85ab9@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/cdfcaaf85ab99b814c62c911232e4ab36c52e200
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101141014.O3S3B_abDdCFiIcHWjjtwQJ5gXefVI-5t8M7U_Umoc8@z>

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 nixos/tests/matrix/mautrix.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/matrix/mautrix.nix b/nixos/tests/matrix/mautrix.nix
index 216d19647a24..e0a890125163 100644
--- a/nixos/tests/matrix/mautrix.nix
+++ b/nixos/tests/matrix/mautrix.nix
@@ -350,16 +350,23 @@ in
               "TGCFG_APPSERVICE__AS_TOKEN=wrong-token",
               "TGCFG_APPSERVICE__HS_TOKEN_FILE=/unused",
           ]:
+              # Each iteration deliberately fails two units. Clear their start
+              # counters so a fast VM exercises the validator, not rate limits.
+              machine.succeed("systemctl stop ${unit}.service")
+              machine.succeed("systemctl reset-failed ${unit}.service ${unit}-registration.service")
               machine.succeed(shlex.join(["printf", "%s\\n", "MEDIA_ENABLED=false", assignment]) + " > ${nativeEnv}")
               # Starting the daemon alone must also fail against a previously
               # generated registration if the environment file changed.
               machine.fail("systemctl start ${unit}.service")
               machine.fail("systemctl restart ${unit}-registration.service")
-              machine.succeed("journalctl -u ${unit}-registration.service -n 25 --no-pager | grep -q 'Native override .* is not supported'")
+              expected = shlex.quote(f"Native override {assignment.split('=', 1)[0]} is not supported")
+              for service in ("${unit}.service", "${unit}-registration.service"):
+                  machine.succeed(f"journalctl -u {service} -n 25 --no-pager | grep -Fq {expected}")
               assert machine.succeed(checksum) == previous
               machine.succeed("printf 'MEDIA_ENABLED=false\\n' > ${nativeEnv}")
               machine.succeed("systemctl start ${unit}-registration.service")
           machine.succeed("printf 'MEDIA_ENABLED=true\\n' > ${nativeEnv}")
+          machine.succeed("systemctl reset-failed ${unit}-registration.service")
           machine.fail("systemctl restart ${unit}-registration.service")
           machine.succeed("journalctl -u ${unit}-registration.service -n 25 --no-pager | grep -q 'Set a persistent public_media.signing_key'")
           assert machine.succeed(checksum) == previous
