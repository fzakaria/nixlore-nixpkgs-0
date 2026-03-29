From: "optionman2018" <optionman2018@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cryptsetup --token-only broken: empty plugin directory, can't load TPM2/FIDO2 token handlers
Date: Sun, 29 Mar 2026 23:21:11 +0000
Message-ID: <504842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504842
X-GitHub-Login: optionman2018
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-cryptenroll --tpm2-device=auto successfully enrolls a TPM2 token into a LUKS2 header
cryptsetup open --token-only then fails because libcryptsetup-token-systemd-tpm2.so is not found
The cryptsetup package hardcodes its plugin search path to $out/lib/cryptsetup/ which is empty
The actual 64-bit .so files are built by the systemd package in a separate store path
systemd-cryptsetup attach works fine because it knows where its own libraries are
Affects all external token types (TPM2, FIDO2, PKCS11)

Reproduction:
sudo systemd-cryptenroll --tpm2-device=auto /dev/sdX
sudo cryptsetup open --token-only --debug /dev/sdX name
# "libcryptsetup-token-systemd-tpm2.so: cannot open shared object file"

Workaround: Use systemd-cryptsetup attach instead of cryptsetup open --token-only

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504842
