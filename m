From: "Wenceslaw" <Wenceslaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] brave: fix VA-API feature flags renamed in Chromium 131+
Date: Thu, 26 Feb 2026 14:23:49 +0000
Message-ID: <494386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494386
X-GitHub-Login: Wenceslaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The `VaapiVideoDecoder` and `VaapiVideoEncoder` Chromium feature flags were renamed to `AcceleratedVideoDecodeLinuxGL` and `AcceleratedVideoEncoder` in Chromium 131. Brave 1.87+ is based on Chromium 145, so the old flags passed by the wrapper are silently ignored, leaving hardware video encode completely disabled and video decode potentially falling back to software.

The same rename was needed in other Chromium-based projects:
- [Vencord/Vesktop#1007](https://github.com/Vencord/Vesktop/pull/1007)

## Testing

Tested on AMD Radeon 860M (RDNA 3.5), Mesa 25.2.6, kernel 6.19.3:

- `vainfo` confirms VA-API encode entrypoints (H.264, HEVC, AV1)
- **Before (old flags):** `brave://gpu` shows "Video Encode: Software only. Hardware acceleration disabled", Encoding section empty
- **After (new flags):** `brave://gpu` shows "Video Encode: Hardware accelerated" with H.264 (baseline/main/high) and AV1 encode profiles listed

## Note

The `google-chrome` and `microsoft-edge` packages have similar outdated comments referencing `VaapiVideoDecoder` but don't actually pass these feature flags in their wrappers, so they are not affected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494386
base-commit: 360b78b5de92154bbe2ae12a79eea01b35b2f5ec
