From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Genymobile/scrcpy <= 3.3.3 Global Buffer Overflow
Date: Sun, 11 Jan 2026 16:09:30 +0000
Message-ID: <479069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479069
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-34449](https://nvd.nist.gov/vuln/detail/CVE-2025-34449)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0001)
- affected package maintainers: cc @Aleksanaa, @Daru-san, @DeltaEvo, @ryand56

## Description

Genymobile/scrcpy versions up to and including 3.3.3 and prior to commit 3e40b24 contain a global buffer overflow vulnerability in the function sc_read32be, invoked via sc_device_msg_deserialize() and process_msgs(). Processing crafted device messages can cause reads beyond the bounds of a global buffer, leading to memory corruption or crashes. This vulnerability can be exploited to cause a denial of service and, under certain conditions, may be leveraged for further exploitation depending on the execution environment and available mitigations.

Affected packages
- `scrcpy` (3.3@nixos-25.05, 3.3.3@nixos-25.11, 3.3.3@nixos-unstable)

## Additional comment
```
Patch: https://github.com/Genymobile/scrcpy/commit/3e40b2473772cea3a23d4932088fd0bc4cc0f52c

Fixed in 3.3.4 https://github.com/Genymobile/scrcpy/releases/tag/v3.3.4
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479069
