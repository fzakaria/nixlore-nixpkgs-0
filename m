From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?installer:_sd-image-aarch64:_confusing_split_between_generic_an?= =?utf-8?q?d_Raspberry_Pi=E2=80=93specific_SD_image_modules?=
Date: Thu, 22 Jan 2026 16:29:33 +0000
Message-ID: <482740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482740
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `sd-image-aarch64.nix` is named as a generic aarch64 SD card image, but it contains a large amount of Raspberry Pi–specific firmware and boot logic. At the same time, there is also `sd-image-raspberrypi.nix`, which in practice targets legacy Raspberry Pi models (e.g. rpi1), which makes it more chaos.

The coexistence of these modules blurs the boundary between generic SBC / architecture-level image support and board- or vendor-specific boot implementations.

Historically, Raspberry Pi served as the de facto default armv7/aarch64 SBC, so this layering was understandable. Today, however, the ecosystem is much broader.

Many modern aarch64 SBCs can boot directly using a standard UEFI-based boot chain (GPT + GRUB or systemd-boot). For example, boards like Radxa Q6A can boot with device trees passed from an edk2-based UEFI firmware, and Raspberry Pi 5 also provides an edk2 implementation that supports ACPI.

In contrast, the current Raspberry Pi–centric assumptions in `sd-image-aarch64.nix` make it difficult to build a generic SD card image for such devices. In practice, this often forces users to fall back to ISO-based installation via USB, even when SD boot is otherwise fully supported by the hardware.

In this context, having Raspberry Pi–specific logic spread across `sd-image-aarch64.nix` makes the design harder to reason about and harder to extend.

I would like to start a discussion about moving Raspberry Pi–specific boot logic out of nixpkgs (possibly into nixos-hardware), and refocusing sd-image-aarch64.nix on building a generic SD card image suitable for modern aarch64 SBCs, using standard boot paths (UEFI + GRUB/systemd-boot, device tree via hardware.deviceTree, or ACPI where applicable).

This would better align NixOS SBC support with modern boot standards and reduce the need for device-specific special cases in nixpkgs.

---

This idea is a part of discussion on `Nix CN Meetup #2`

CC: @ElvishJerricco @samueldr @blaggacao @RadxaYuntian

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482740
