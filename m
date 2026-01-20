From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ESPHome vulnerable to denial-of-service via out-of-bounds check bypass in the API component
Date: Tue, 20 Jan 2026 08:43:27 +0000
Message-ID: <481887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481887
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-23833](https://nvd.nist.gov/vuln/detail/CVE-2026-23833)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0058)
- affected package maintainers: cc @mweinelt, @globin, @fabaff, @dotlambda

## Description

ESPHome is a system to control microcontrollers remotely through Home Automation systems. In versions 2025.9.0 through 2025.12.6, an integer overflow in the API component's protobuf decoder allows denial-of-service attacks when API encryption is not used. The bounds check `ptr + field_length > end` in `components/api/proto.cpp` can overflow when a malicious client sends a large `field_length` value. This affects all ESPHome device platforms (ESP32, ESP8266, RP2040, LibreTiny). The overflow bypasses the out-of-bounds check, causing the device to read invalid memory and crash. When using the plaintext API protocol, this attack can be performed without authentication. When noise encryption is enabled, knowledge of the encryption key is required. Users should upgrade to ESPHome 2025.12.7 or later to receive a patch, enable API encryption with a unique key per device, and follow the Security Best Practices.

Affected packages
- `esphome` (2025.4.2@nixos-25.05, 2025.11.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/esphome/esphome/security/advisories/GHSA-4h3h-63v6-88qx
Upstream patch: https://github.com/esphome/esphome/commit/69d7b6e9210390051318bd8e6410727689de08d6
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481887
