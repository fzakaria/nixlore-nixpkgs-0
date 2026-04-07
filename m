From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deviceTree: apply_overlays: Use libufdt instead of libfdt
Date: Tue, 07 Apr 2026 18:24:12 +0000
Message-ID: <506429.c4201299422@nixpkgs.nixlore.dev>
In-Reply-To: <506429@nixpkgs.nixlore.dev>
References: <506429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506429#issuecomment-4201299422
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tentative nack until I review this in detail and am reasonably certain the Android libfdt is actually feature complete.

Happy to help answer any questions and help provide pointers to relevant places! Google's intro is here: https://source.android.com/docs/core/architecture/dto/optimize#libufdt

libufdt is used in production Android devices during boot, so I'm reasonably confident it's feature complete. It primarily differs from libfdt in that it creates an actual tree structure for the devicetree. This doesn't necessarily enable it to get better diagnostics; there's some infra/structural changes that enable the better logging: libfdt tries to be libc-less and relies on the caller to provide services (see the the `-FDT_ERR_NOSPACE` loop we had previously). libufdt has [stubs](https://android.googlesource.com/platform/system/libufdt/+/refs/heads/main-kernel/sysdeps/libufdt_sysdeps_posix.c) that need to be implemented based on the system platform: POSIX is provided out of the box and leaves it to vendor/OEM to implement the stubs for UEFI as applicable.
