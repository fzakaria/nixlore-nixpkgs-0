From: "Mac-Coleman" <Mac-Coleman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krita: canvas graphics acceleration cannot be enabled
Date: Tue, 23 Jun 2026 23:30:31 +0000
Message-ID: <534771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534771
X-GitHub-Login: Mac-Coleman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

In Krita 6.0.1, Canvas Graphics Acceleration can not be enabled. The option to enable this setting is grayed out and cannot be interacted with.

### Steps to reproduce

1. Install the `krita` package from the Nixpkgs 26.05 channel.
2. Launch Krita
3. In the bar at the top, click "Settings" then "Configure Krita".
4. In the window that appears, click "Display" from the bar on the left.
5. In the main window, the checkbox for `Canvas Graphics Acceleration` is grayed out and unchecked, and all the settings beneath it are also grayed out.
6. Features that rely on canvas graphics acceleration, like continuous zooming/rotation, are a bit laggy.

### Expected behaviour

The `Canvas Graphics Acceleration` option should be checkable.

If you follow the same steps with the Krita 6.0.1 AppImage and run it with `appimage-run` instead, the option to enable Canvas Graphics Acceleration is checkable and allows other settings related to it such as the Preferred Renderer to be changed.

### Screenshots

https://github.com/user-attachments/assets/de2a6c36-0f93-413f-b318-5400e8f7d5bc
As you can see in the image, the checkbox for Canvas Graphics Acceleration is grayed out.

### Relevant log output
```console

```
### Additional context

Nothing in the log output seemed relevant to the graphics being disabled. Here is the system information detected by Krita, which seemed most relevant:
```
Krita

 Version: 6.0.1
 Hidpi: true

Qt

  Version (compiled): 6.11.0
  Version (loaded): 6.11.0

OS Information

  Build ABI: x86_64-little_endian-lp64
  Build CPU: x86_64
  CPU: x86_64
  Kernel Type: linux
  Kernel Version: 6.18.35
  Pretty Productname: NixOS 26.05 (Yarara)
  Product Type: nixos
  Product Version: 26.05
  Desktop: KDE
  Appimage build: No

Locale

  Languages: en_Latn_US, en_US, en_Latn, en
  C locale: en_US.UTF-8
  QLocale current: en
  QLocale system: en
  QTextCodec for locale: UTF-8

OpenGL Info
 

QPA OpenGL Detection Info 
  supportsDesktopGL: false 
  supportsOpenGLES: false 
  isQtPreferOpenGLES: false 
  Detected renderers: 

Hardware Information

  GPU Acceleration: none
  Memory: 15768 Mb
  Number of Cores: 12
  Swap Location: /tmp
  Built for: sse2
  Base instruction set: fma3+avx2
  Supported instruction sets: fma3+avx2 avx2 fma3+avx avx fma3+sse4.2 sse4.2 sse4.1 ssse3 sse3 sse2 

Current Settings

  Current Swap Location: /tmp
  Current Swap Location writable: true
  Undo Enabled: true
  Undo Stack Limit: 200
  Use OpenGL: false
  Use OpenGL Texture Buffer: false
  Disable Vector Optimizations: false
  Disable AVX Optimizations: false
  Canvas State: OPENGL_SUCCESS
  Autosave Interval: 420
  Use Backup Files: true
  Number of Backups Kept: 1
  Backup File Suffix: ~
  Backup Location: Same Folder as the File
  Backup Location writable: false
  Resource Location: /home/mac/.local/share/krita
  Use Win8 Pointer Input: false
  Use RightMiddleTabletButton Workaround: false
  Levels of Detail Enabled: false
  Use Zip64: false


Loaded Python Plugins
	colorspace
	comics_project_management_tools
	documenttools
	exportlayers
	filtermanager
	lastdocumentsdocker
	mutator
	plugin_importer
	quick_settings_docker
	scripter
	tenbrushes
	tenscripts
	workflow_buttons
	colorspace
	comics_project_management_tools
	documenttools
	exportlayers
	filtermanager
	lastdocumentsdocker
	mutator
	plugin_importer
	quick_settings_docker
	scripter
	tenbrushes
	tenscripts
	workflow_buttons
	colorspace
	comics_project_management_tools
	documenttools
	exportlayers
	filtermanager
	lastdocumentsdocker
	mutator
	plugin_importer
	quick_settings_docker
	scripter
	tenbrushes
	tenscripts
	workflow_buttons


OpenGL Info
 

QPA OpenGL Detection Info 
  supportsDesktopGL: false 
  supportsOpenGLES: false 
  isQtPreferOpenGLES: false 
  Detected renderers: 
Display Information
Number of screens: 1
	Screen: 0
		Name: eDP-1
		Depth: 24
		Scale: 1
		Physical DPI141.585
		Logical DPI96
		Physical Size: 344, 194
		Position: 0, 0
		Resolution in pixels: 1920x1080
		Manufacturer: 
		Model: 
		Refresh Rate: 60.0495
		Serial Number: 


```
Additionally, here is the output of `glxinfo -B` from the `mesa-demos` package.
```
name of display: :0
display: :0  screen: 0
direct rendering: Yes
Extended renderer info (GLX_MESA_query_renderer):
    Vendor: Intel (0x8086)
    Device: Mesa Intel(R) UHD Graphics 630 (CFL GT2) (0x3e9b)
    Version: 26.1.2
    Accelerated: yes
    Video memory: 15768MB
    Unified memory: yes
    Preferred profile: core (0x1)
    Max core profile version: 4.6
    Max compat profile version: 4.6
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 3.2
OpenGL vendor string: Intel
OpenGL renderer string: Mesa Intel(R) UHD Graphics 630 (CFL GT2)
OpenGL core profile version string: 4.6 (Core Profile) Mesa 26.1.2
OpenGL core profile shading language version string: 4.60
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile

OpenGL version string: 4.6 (Compatibility Profile) Mesa 26.1.2
OpenGL shading language version string: 4.60
OpenGL context flags: (none)
OpenGL profile mask: compatibility profile

OpenGL ES profile version string: OpenGL ES 3.2 Mesa 26.1.2
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20

```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11, nixos-25.11-25.11"`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`

### Notify maintainers

@sifmelcara

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534771
