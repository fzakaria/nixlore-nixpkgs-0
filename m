From: "W1Z44RD" <W1Z44RD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?steam:_Proton_11_(Wine_11)_DX12_games_fail_=E2=80=94_"DirectX_1?= =?utf-8?q?2_is_not_supported"?=
Date: Fri, 01 May 2026 23:31:21 +0000
Message-ID: <515660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515660
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

DX12 games fail to launch under any Proton build based on Wine 11 (Valve Proton Experimental, Proton 11.0-beta, CachyOS Proton 11). Games either show a "DirectX 12 is not supported on your system" error dialog, or launch with 100% CPU usage and ~5 FPS (suggesting VKD3D software fallback).

Proton builds based on Wine 10 (GE-Proton 10-34, CachyOS Proton 10) work correctly with the same games on the same system.

## Steps to Reproduce

1. Install any DX12 game via Steam (e.g. Marvel Rivals, The Finals)
2. Set compatibility tool to Proton Experimental (Wine 11 based) or Proton 11.0-beta
3. Launch the game

**Expected:** Game launches normally with Vulkan-translated DX12  
**Actual:** "DirectX 12 is not supported on your system" error, or game runs at ~5 FPS with 100% CPU (VKD3D software fallback)

## Workaround

Use GE-Proton 10-34 or any Proton 10.x build (Wine 10 based). These work correctly.

## System Information

- **NixOS:** 25.11.20260429.755f5aa (Xantusia)
- **Kernel:** 7.0.2 (CachyOS custom)
- **GPU:** AMD Radeon RX 7900 XTX (RDNA3)
- **Mesa:** 26.0.4 (RADV Vulkan driver)
- **Steam package:** 1.0.0.85
- **Display:** Wayland (Hyprland)

## Tested Proton Versions

| Proton Build | Wine Base | DX12 Status |
|---|---|---|
| GE-Proton 10-34 | Wine 10 | ✅ Works |
| CachyOS Proton 10 | Wine 10 | ✅ Works |
| Proton Experimental | Wine 11 | ❌ DX12 error |
| Proton 11.0-beta | Wine 11 | ❌ DX12 error |
| CachyOS Proton 11.0-20260428 | Wine 11 | ❌ DX12 error |


**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515660
