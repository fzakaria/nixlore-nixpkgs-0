From: "TorosFanny" <TorosFanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_freecad:_fix_crash_on_GNOME/Wayland_when_opening/sa?= =?utf-8?q?ving_files_by_addi=E2=80=A6?=
Date: Thu, 14 May 2026 07:48:34 +0000
Message-ID: <520037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520037
X-GitHub-Login: TorosFanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### **Summary**

This PR fixes a critical issue where FreeCAD crashes or hangs on GNOME (specifically in Wayland sessions) whenever a file dialog is triggered (e.g., "Open", "Save", or "Save As"). 

#### **Root Cause**

The crash is caused by the absence of GSettings schemas in the application's environment. When FreeCAD (a Qt application) attempts to invoke the system's file portal or GTK-based dialogs, the underlying GLib/GTK libraries fail to find necessary configuration metadata (schemas), leading to a deadlock or segmentation fault. 

#### **Changes**

* Modified `qtWrapperArgs` in `pkgs/applications/science/geometry/freecad/package.nix`. 

* Prefixed `XDG_DATA_DIRS` with the paths to `gsettings-desktop-schemas` and `gtk3`. 

* Added `gsettings-desktop-schemas` and `gtk3` to the package dependencies to ensure schema availability. 

#### **Technical Details**

The following environment variable is now injected into the FreeCAD wrapper:

```bash
--prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}"

```

#### **Verification**

* **Environment**: NixOS 26.05/Unstable, GNOME 49.4 (Wayland).
* **Result**: Successfully opened and saved files without any UI hangs or terminal errors. Font sizes and icon scales remain consistent with the default Qt behavior.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520037
base-commit: 62b115397ad52504108116da8e005821e4632185
