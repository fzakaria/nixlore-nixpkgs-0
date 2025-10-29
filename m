From: "filiptrplan" <filiptrplan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: simple-scan: fails to save / open file dialog
Date: Wed, 29 Oct 2025 12:05:15 +0000
Message-ID: <456710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456710
X-GitHub-Login: filiptrplan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I can't save the scans I am doing on my scanner. Currently, I am printing to PDF and saving the files that way but it is not ideal.

### Steps to reproduce

1. Scan the file
2. Click the "Save document to file" button

### Expected behaviour

A dialogue should pop up asking me where to save the file.

### Screenshots

_No response_

### Relevant log output

```console
[+0.00s] DEBUG: simple-scan.vala:2016: Starting simple-scan 46.0, PID=25786
[+0.01s] DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’

(simple-scan:25786): Gtk-WARNING **: 12:57:36.272: Theme parser error: gtk.css:5:1-133: Failed to import: Error opening file /nix/store/9kjwr2ji9w9rzai763axlq8kq81a587m-gnome-themes-extra-3.28/share/themes/Adwaita-dark/gtk-4.0/gtk.css: No such file or directory
[+0.04s] DEBUG: _g_io_module_get_default: Found default implementation dconf (DConfSettingsBackend) for ‘gsettings-backend’
[+0.07s] DEBUG: app-window.vala:1436: Loading state from /home/filip/.config/simple-scan/state
[+0.07s] DEBUG: app-window.vala:1415: Restoring window to 1265x1392 pixels
[+0.29s] DEBUG: scanner.vala:1619: sane_init () -> SANE_STATUS_GOOD
[+0.29s] DEBUG: scanner.vala:1625: SANE version 1.3.1
[+0.29s] DEBUG: scanner.vala:1686: Requesting redetection of scan devices
[+0.29s] DEBUG: scanner.vala:863: Processing request
[+0.40s] DEBUG: app-window.vala:1512: Saving state to /home/filip/.config/simple-scan/state
[+5.90s] DEBUG: scanner.vala:348: sane_get_devices () -> SANE_STATUS_GOOD
[+5.90s] DEBUG: scanner.vala:374: Device: name="hpaio:/usb/Smart_Tank_710-720_series?serial=CN27M570SM" vendor="Hewlett-Packard" model="Smart_Tank_710-720_series" type="all-in-one"
[+5.90s] DEBUG: scanner.vala:374: Device: name="airscan:e0:HP Smart Tank 710-720 series [2715DC] (USB)" vendor="eSCL" model="HP Smart Tank 710-720 series [2715DC] (USB)" type="ip=127.0.0.1, ::1"

(simple-scan:25786): Gdk-WARNING **: 12:57:42.163: vkAcquireNextImageKHR(): A swapchain no longer matches the surface properties exactly, but can still be used to present to the surface successfully. (VK_SUBOPTIMAL_KHR) (1000001003)
[+6.00s] DEBUG: app-window.vala:1512: Saving state to /home/filip/.config/simple-scan/state

(simple-scan:25786): Gdk-WARNING **: 12:57:44.726: vkAcquireNextImageKHR(): A swapchain no longer matches the surface properties exactly, but can still be used to present to the surface successfully. (VK_SUBOPTIMAL_KHR) (1000001003)
[+8.56s] DEBUG: app-window.vala:1512: Saving state to /home/filip/.config/simple-scan/state
[+9.28s] DEBUG: app-window.vala:1512: Saving state to /home/filip/.config/simple-scan/state
[+10.60s] DEBUG: simple-scan.vala:1822: Requesting scan at 300 dpi from device 'airscan:e0:HP Smart Tank 710-720 series [2715DC] (USB)'
[+10.60s] DEBUG: scanner.vala:1777: Scanner.scan ("airscan:e0:HP Smart Tank 710-720 series [2715DC] (USB)", dpi=300, scan_mode=ScanMode.COLOR, depth=8, type=single, side=both, paper_width=0, paper_height=0, brightness=0, contrast=0, delay=0ms)
[+10.60s] DEBUG: scanner.vala:863: Processing request
[+10.63s] DEBUG: scanner.vala:924: sane_open ("airscan:e0:HP Smart Tank 710-720 series [2715DC] (USB)") -> SANE_STATUS_GOOD
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (0)
[+10.63s] DEBUG: scanner.vala:795: Option 0: title='Number of options' type=int size=4 cap=soft-detect
[+10.63s] DEBUG: scanner.vala:798:   Description: Read-only option that specifies how many options a specific device supports.
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (1)
[+10.63s] DEBUG: scanner.vala:795: Option 1: name='standard' title='Standard' type=group size=0
[+10.63s] DEBUG: scanner.vala:798:   Description: Source, mode and resolution options
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (2)
[+10.63s] DEBUG: scanner.vala:795: Option 2: name='resolution' title='Scan resolution' type=int size=4 unit=dpi values=[75, 100, 150, 200, 300, 400, 600, 1200] cap=soft-select,soft-detect
[+10.63s] DEBUG: scanner.vala:798:   Description: Sets the resolution of the scanned image.
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (3)
[+10.63s] DEBUG: scanner.vala:795: Option 3: name='mode' title='Scan mode' type=string size=6 values=["Color", "Gray"] cap=soft-select,soft-detect
[+10.63s] DEBUG: scanner.vala:798:   Description: Selects the scan mode (e.g., lineart, monochrome, or color).
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (4)
[+10.63s] DEBUG: scanner.vala:795: Option 4: name='scan-intent' title='Scan intent' type=string size=17 values=["*unset*", "Document", "Text and Graphic", "Photo", "Preview"] cap=soft-select,soft-detect
[+10.63s] DEBUG: scanner.vala:798:   Description: Optimize scan for Text/Photo/etc.
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (5)
[+10.63s] DEBUG: scanner.vala:795: Option 5: name='source' title='Scan source' type=string size=8 values=["Flatbed"] cap=soft-select,soft-detect
[+10.63s] DEBUG: scanner.vala:798:   Description: Selects the scan source (such as a document-feeder).
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (6)
[+10.63s] DEBUG: scanner.vala:795: Option 6: name='geometry' title='Geometry' type=group size=0
[+10.63s] DEBUG: scanner.vala:798:   Description: Scan area and media size options
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (7)
[+10.63s] DEBUG: scanner.vala:795: Option 7: name='tl-x' title='Top-left x' type=fixed size=4 unit=mm min=0.000000, max=215.899994, quant=0 cap=soft-select,soft-detect
[+10.63s] DEBUG: scanner.vala:798:   Description: Top-left x position of scan area.
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (8)
[+10.63s] DEBUG: scanner.vala:795: Option 8: name='tl-y' title='Top-left y' type=fixed size=4 unit=mm min=0.000000, max=297.010666, quant=0 cap=soft-select,soft-detect
[+10.63s] DEBUG: scanner.vala:798:   Description: Top-left y position of scan area.
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (9)
[+10.63s] DEBUG: scanner.vala:795: Option 9: name='br-x' title='Bottom-right x' type=fixed size=4 unit=mm min=0.000000, max=215.899994, quant=0 cap=soft-select,soft-detect
[+10.63s] DEBUG: scanner.vala:798:   Description: Bottom-right x position of scan area.
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (10)
[+10.63s] DEBUG: scanner.vala:795: Option 10: name='br-y' title='Bottom-right y' type=fixed size=4 unit=mm min=0.000000, max=297.010666, quant=0 cap=soft-select,soft-detect
[+10.63s] DEBUG: scanner.vala:798:   Description: Bottom-right y position of scan area.
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (11)
[+10.63s] DEBUG: scanner.vala:795: Option 11: name='enhancement' title='Enhancement' type=group size=0
[+10.63s] DEBUG: scanner.vala:798:   Description: Image modification options
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (12)
[+10.63s] DEBUG: scanner.vala:795: Option 12: name='brightness' title='Brightness' type=fixed size=4 unit=percent min=-100.000000, max=100.000000, quant=65536 cap=soft-select,soft-detect,emulated
[+10.63s] DEBUG: scanner.vala:798:   Description: Controls the brightness of the acquired image.
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (13)
[+10.63s] DEBUG: scanner.vala:795: Option 13: name='contrast' title='Contrast' type=fixed size=4 unit=percent min=-100.000000, max=100.000000, quant=65536 cap=soft-select,soft-detect,emulated
[+10.63s] DEBUG: scanner.vala:798:   Description: Controls the contrast of the acquired image.
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (14)
[+10.63s] DEBUG: scanner.vala:795: Option 14: name='shadow' title='Shadow' type=fixed size=4 unit=percent min=0.000000, max=100.000000, quant=65536 cap=soft-select,soft-detect,emulated
[+10.63s] DEBUG: scanner.vala:798:   Description: Selects what radiance level should be considered "black".
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (15)
[+10.63s] DEBUG: scanner.vala:795: Option 15: name='highlight' title='Highlight' type=fixed size=4 unit=percent min=0.000000, max=100.000000, quant=65536 cap=soft-select,soft-detect,emulated
[+10.63s] DEBUG: scanner.vala:798:   Description: Selects what radiance level should be considered "white".
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (16)
[+10.63s] DEBUG: scanner.vala:795: Option 16: name='analog-gamma' title='Analog gamma correction' type=fixed size=4 min=0.099991, max=4.000000, quant=0 cap=soft-select,soft-detect,emulated
[+10.63s] DEBUG: scanner.vala:798:   Description: Analog gamma-correction
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (17)
[+10.63s] DEBUG: scanner.vala:795: Option 17: name='negative' title='Negative' type=bool size=4 cap=soft-select,soft-detect,emulated
[+10.63s] DEBUG: scanner.vala:798:   Description: Swap black and white
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (18)
[+10.63s] DEBUG: scanner.vala:795: Option 18: name='adf-justification-x' title='ADF Width Justification' type=string size=1 cap=soft-detect,inactive
[+10.63s] DEBUG: scanner.vala:798:   Description: ADF width justification (left/right/center)
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (19)
[+10.63s] DEBUG: scanner.vala:795: Option 19: name='adf-justification-y' title='ADF Height Justification' type=string size=1 cap=soft-detect,inactive
[+10.63s] DEBUG: scanner.vala:798:   Description: ADF height justification (top/bottom/center)
[+10.63s] DEBUG: scanner.vala:1002: sane_get_option_descriptor (20)
[+10.63s] DEBUG: scanner.vala:602: sane_control_option (5, SANE_ACTION_SET_VALUE, source="Flatbed") -> (SANE_STATUS_GOOD, "Flatbed")
[+10.63s] DEBUG: scanner.vala:602: sane_control_option (3, SANE_ACTION_SET_VALUE, mode="Color") -> (SANE_STATUS_GOOD, "Color")
[+10.63s] DEBUG: scanner.vala:514: sane_control_option (2, SANE_ACTION_SET_VALUE, resolution=300) -> (SANE_STATUS_GOOD, 300)
[+10.63s] DEBUG: scanner.vala:584: sane_control_option (9, SANE_ACTION_SET_VALUE, br-x=option.range.max=215.899994) -> (SANE_STATUS_GOOD)
[+10.63s] DEBUG: scanner.vala:584: sane_control_option (10, SANE_ACTION_SET_VALUE, br-y=option.range.max=297.010666) -> (SANE_STATUS_GOOD)
[+10.63s] DEBUG: scanner.vala:430: scale_fixed: scaling 0 [min: -100, max: 100] to 0.000000 [min: -100.000000, max: 100.000000]
[+10.63s] DEBUG: scanner.vala:554: sane_control_option (12, SANE_ACTION_SET_VALUE, brightness=0.000000) -> (SANE_STATUS_GOOD, 0.000000)
[+10.63s] DEBUG: scanner.vala:430: scale_fixed: scaling 0 [min: -100, max: 100] to 0.000000 [min: -100.000000, max: 100.000000]
[+10.63s] DEBUG: scanner.vala:554: sane_control_option (13, SANE_ACTION_SET_VALUE, contrast=0.000000) -> (SANE_STATUS_GOOD, 0.000000)
[+10.71s] DEBUG: app-window.vala:1512: Saving state to /home/filip/.config/simple-scan/state
[+10.74s] DEBUG: scanner.vala:1352: sane_start (page=0, pass=0) -> SANE_STATUS_GOOD
[+10.74s] DEBUG: scanner.vala:1389: sane_get_parameters () -> SANE_STATUS_GOOD
[+10.74s] DEBUG: scanner.vala:1401: Parameters: format=SANE_FRAME_RGB last_frame=SANE_TRUE bytes_per_line=7650 pixels_per_line=2550 lines=3508 depth=8
[+10.74s] DEBUG: simple-scan.vala:1717: Page is 2550 pixels wide, 3508 pixels high, 8 bits per pixel
[+10.76s] DEBUG: simple-scan.vala:1651: Getting color profile for device airscan:e0:HP Smart Tank 710-720 series [2715DC] (USB)
[+10.80s] DEBUG: simple-scan.vala:1671: Unable to find colord device airscan:e0:HP Smart Tank 710-720 series [2715DC] (USB): The name org.freedesktop.ColorManager was not provided by any .service files
[+25.14s] DEBUG: scanner.vala:1475: sane_read (7651) -> (SANE_STATUS_GOOD, 7651)
[+25.14s] DEBUG: scanner.vala:1475: sane_read (15300) -> (SANE_STATUS_GOOD, 15300)
...
[+25.17s] DEBUG: scanner.vala:1475: sane_read (15300) -> (SANE_STATUS_GOOD, 15300)
[+25.17s] DEBUG: scanner.vala:1475: sane_read (15300) -> (SANE_STATUS_GOOD, 7649)
[+25.17s] DEBUG: scanner.vala:1475: sane_read (15301) -> (SANE_STATUS_EOF, 0)
[+25.17s] DEBUG: scanner.vala:1325: sane_cancel ()
[+25.21s] DEBUG: autosave-manager.vala:363: Autosaving page pixels to /home/filip/.cache/simple-scan/autosaves/80176848.pixels
[+25.22s] DEBUG: autosave-manager.vala:295: Autosaving book information
[+25.22s] DEBUG: autosave-manager.vala:312: Autosaving page page-0
[+25.32s] DEBUG: app-window.vala:1512: Saving state to /home/filip/.config/simple-scan/state
[+35.33s] CRITICAL: g_filename_to_uri: assertion 'filename != NULL' failed
[+35.33s] CRITICAL: g_file_new_for_uri: assertion 'uri != NULL' failed
[+35.34s] WARNING: app-window.vala:472: Failed to open save dialog: Dismissed by user
[+36.90s] CRITICAL: g_filename_to_uri: assertion 'filename != NULL' failed
[+36.90s] CRITICAL: g_file_new_for_uri: assertion 'uri != NULL' failed
[+36.91s] WARNING: app-window.vala:472: Failed to open save dialog: Dismissed by user
[+37.35s] CRITICAL: g_filename_to_uri: assertion 'filename != NULL' failed
[+37.35s] CRITICAL: g_file_new_for_uri: assertion 'uri != NULL' failed
[+37.36s] WARNING: app-window.vala:472: Failed to open save dialog: Dismissed by user
[+37.56s] CRITICAL: g_filename_to_uri: assertion 'filename != NULL' failed
[+37.56s] CRITICAL: g_file_new_for_uri: assertion 'uri != NULL' failed
[+37.57s] WARNING: app-window.vala:472: Failed to open save dialog: Dismissed by user
[+37.74s] CRITICAL: g_filename_to_uri: assertion 'filename != NULL' failed
[+37.74s] CRITICAL: g_file_new_for_uri: assertion 'uri != NULL' failed
[+37.75s] WARNING: app-window.vala:472: Failed to open save dialog: Dismissed by user
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.4, NixOS, 25.05 (Warbler), 25.05.20251024.8afadc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/fj740qggny9yfklica7jq81v8xjfinw5-source`


### Notify maintainers



---
@bobby285271 @hedning @jtojnar @dasj19

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456710
