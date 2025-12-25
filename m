From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rclone-ui_2.8.1_=E2=86=92_3.1.3?=
Date: Thu, 25 Dec 2025 20:42:09 +0000
Message-ID: <473895.c3691731995@nixpkgs.nixlore.dev>
In-Reply-To: <473895@nixpkgs.nixlore.dev>
References: <473895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473895#issuecomment-3691731995
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, the issue is that `tao-macros` is present twice with the same version number in the lockfile.
See: https://github.com/rclone-ui/rclone-ui/blob/fcaf867cdef09d5812cfbfc94935253ea975aa2a/src-tauri/Cargo.lock#L5893-L5912

Neither the offical `cargo vendor` logic, and the custom `fetchCargoVendor` logic handles this situation at the moment (see https://github.com/NixOS/nixpkgs/pull/387337 for a proposed solution).

You can work around this by choosing one of the two instances of the same package, and removing it from the lockfile manually.
Usually the git source is the "better" source, so you can usually just remove the non-git source and it should work fine.

Important: if you're using `buildRustPacakge` then patches that affect vendoring should be placed inside `cargoPatches` instead of `patches`.

If you're just using `fetchCargoVendor` by itself, you have to make sure to pass the patch to the fetcher as well.
