From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?FFmpeg_before_9.0_has_a_signed_integer_overflow_in_libavformat/?= =?utf-8?q?mov.c._=E2=80=A6?=
Date: Thu, 24 Sep 2026 08:51:55 +0000
Message-ID: <566439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566439
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2738)

## [CVE-2026-96611](https://nvd.nist.gov/vuln/detail/CVE-2026-96611)

**6.9 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**FFmpeg before 9.0 has a signed integer overflow in libavformat/mov.c. …**
FFmpeg before 9.0 has a signed integer overflow in libavformat/mov.c. In mov_read_ispe(), uint32_t width/height values from a crafted HEIF ispe box are stored into signed int fields without bounds checking, allowing values exceeding INT_MAX to become negative. In read_image_grid(), accumulating these values causes signed integer overflow (undefined behavior per C17 section 6.5), which on x86 wraps to a small positive value, bypassing downstream validity checks.

### References

- https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/23455
- https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/059eb2e853c1f62b8df1b73be9318061a7a21b0b

### Affected packages

- `ffmpeg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_4` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_4+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_6+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_7` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_7+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_8+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_9` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_9+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg-full+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_4-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_4-full+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_6-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_6-full+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_7-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_7-full+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_8-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_8-full+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_9-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_9-full+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg-headless+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_4-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_4-headless+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_6-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_6-headless+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_7-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_7-headless+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_8-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_8-headless+in%3Atitle+-%3E+in%3Atitle))
- `ffmpeg_9-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_9-headless+in%3Atitle+-%3E+in%3Atitle))
- `pkgsRocm.ffmpeg-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.ffmpeg-full+in%3Atitle+-%3E+in%3Atitle))
- `pkgsRocm.ffmpeg_8-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.ffmpeg_8-full+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @jopejoe1, @emilazy, @Atemu

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566439
