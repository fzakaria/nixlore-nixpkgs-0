From: "Systemabel" <Systemabel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasticity 25.3.x: stuttering & lag, unusable
Date: Fri, 06 Feb 2026 19:16:41 +0000
Message-ID: <487729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487729
X-GitHub-Login: Systemabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hi, I'm not sure whether this should go here or to the developers of Plasticity, but I'm starting here, since I found an old closed issue that seems similar to this, and it was solved.

In the update from 25.2.11 to 25.3.7, performance dropped very much and now dragging the mouse had a second or two of a delay and 3-5 fps. The scene renders, but the delay and choppiness renders the program unusable.

I compared logs for a few different versions and flag combinations. First, the log of Plasticity when the bug is present:

   25.3.7 log: ➜ ~ 𝘹 Plasticity
```
12:41:29.985 › MAIN: Process starting...
12:41:29.987 › MAIN: Application version 25.3.7
12:41:29.989 › MAIN: ...Process started

DevTools listening on ws://127.0.0.1:9223/devtools/browser/c374dc7d-7cff-4171-a1b8-0e00e511dd7b
12:41:30.045 › MAIN: App ready
loading file:///nix/store/yl3pjdj64i049zvmnzb1j3i9v28xbg9y-plasticity-25.3.7/lib/Plasticity/resources/app/.webpack/renderer/app_window/index.html file:///nix/store/yl3pjdj64i049zvmnzb1j3i9v28xbg9y-plasticity-25.3.7/lib/Plasticity/resources/app/.webpack/renderer/app_window/index.html
[173460:0206/124130.109055:FATAL:gpu_init.cc(497)] Passthrough is not supported, GL is egl, ANGLE is
[173424:0206/124130.585046:ERROR:gpu_process_host.cc(957)] GPU process exited unexpectedly: exit_code=133
[173512:0206/124130.665534:FATAL:gpu_init.cc(497)] Passthrough is not supported, GL is egl, ANGLE is
[173424:0206/124131.133134:ERROR:gpu_process_host.cc(957)] GPU process exited unexpectedly: exit_code=133
[173534:0206/124131.204028:FATAL:gpu_init.cc(497)] Passthrough is not supported, GL is egl, ANGLE is
[173424:0206/124131.679397:ERROR:gpu_process_host.cc(957)] GPU process exited unexpectedly: exit_code=133
12:41:31.942 › RENDER: Process starting...
12:41:32.250 › RENDER: License validity: true
12:41:32.905 › RENDER: ... Process started
[173562:0206/124132.982812:ERROR:gl_utils.cc(402)] [.WebGL-0x31000f23100]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[173562:0206/124133.144668:ERROR:gl_utils.cc(402)] [.WebGL-0x31000f23100]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[173562:0206/124133.183557:ERROR:gl_utils.cc(402)] [.WebGL-0x31000f23100]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[173562:0206/124133.278445:ERROR:gl_utils.cc(402)] [.WebGL-0x31000f23100]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels (this message will no longer repeat)
12:41:33.284 › MAIN: Main window loaded
```
Here is the log from 25.2.11, where the bug was not present.

   25.2.11 log: ➜ ~ 𝘹 Plasticity
``` 
12:04:29.177 › MAIN: Process starting...
12:04:29.180 › MAIN: Application version 25.2.11
12:04:29.181 › MAIN: ...Process started

DevTools listening on ws://127.0.0.1:9223/devtools/browser/1948b696-e984-4218-984a-e0a156979217
12:04:29.263 › MAIN: App ready
[139803:0206/120429.275958:ERROR:backend_impl.cc(2020)] Invalid file version or magic
[140196:0206/120429.324016:ERROR:gpu_init.cc(481)] Passthrough is not supported, GL is egl, ANGLE is
12:04:29.604 › RENDER: Process starting...
12:04:29.891 › RENDER: License validity: true
12:04:30.492 › RENDER: ... Process started
12:04:30.795 › MAIN: Main window loaded
[140196:0206/120430.830296:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
[140196:0206/120430.855140:ERROR:gles2_cmd_decoder.cc(11268)] [.WebGL-0x291401e5c000]RENDER WARNING: Render count or primcount is 0.
[140196:0206/120430.856458:ERROR:gles2_cmd_decoder.cc(11268)] [.WebGL-0x291401e5c000]RENDER WARNING: Render count or primcount is 0.
[140196:0206/120430.856532:ERROR:gles2_cmd_decoder.cc(11268)] [.WebGL-0x291401e5c000]RENDER WARNING: Render count or primcount is 0.
[140196:0206/120430.856586:ERROR:gles2_cmd_decoder.cc(11268)] [.WebGL-0x291401e5c000]RENDER WARNING: Render count or primcount is 0.
[140196:0206/120431.299455:ERROR:gles2_cmd_decoder.cc(11268)] [.WebGL-0x291401e5c000]RENDER WARNING: Render count or primcount is 0.
[140196:0206/120431.314370:ERROR:gles2_cmd_decoder.cc(11268)] [.WebGL-0x291401e5c000]RENDER WARNING: Render count or primcount is 0.
...
[140196:0206/120435.423139:ERROR:logger.cc(46)] Too many GL errors, not reporting any more for this context. use --disable-gl-error-limit to see all errors.
[140196:0206/120607.827654:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
[140196:0206/120607.829830:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 3 times!
```
On 25.2.11, when running plasticity with --disable-gpu-sandbox --use-gl=egl, errors disappeared and performance was still strong.

   25.2.11 log: ➜ ~ 𝘹 Plasticity --disable-gpu-sandbox --use-gl=egl
``` 
12:17:22.943 › MAIN: Process starting...
12:17:22.946 › MAIN: Application version 25.2.11
12:17:22.946 › MAIN: ...Process started

DevTools listening on ws://127.0.0.1:9223/devtools/browser/d1195b21-da53-43cb-9d33-0185248dc817
12:17:23.022 › MAIN: App ready
12:17:23.319 › RENDER: Process starting...
12:17:23.590 › RENDER: License validity: true
12:17:24.140 › RENDER: ... Process started
12:17:24.341 › MAIN: Main window loaded
```
When using the same flags on 25.3.7 or 25.3.8, no change in performance, but fewer errors. The output here is the same for 25.3.7, 25.3.8, and with or without the --use-gl=egl flag.

   25.3.7 log: ➜ ~ 𝘹 Plasticity --disable-gpu-sandbox
```
 ➜ ~ 𝘹 Plasticity --disable-gpu-sandbox                                                                                                                                                     took 2m13s
12:43:47.887 › MAIN: Process starting...
12:43:47.888 › MAIN: Application version 25.3.7
12:43:47.890 › MAIN: ...Process started

DevTools listening on ws://127.0.0.1:9223/devtools/browser/b1c0363d-8956-4f32-840b-7f57a49aa09b
12:43:47.942 › MAIN: App ready
loading file:///nix/store/yl3pjdj64i049zvmnzb1j3i9v28xbg9y-plasticity-25.3.7/lib/Plasticity/resources/app/.webpack/renderer/app_window/index.html file:///nix/store/yl3pjdj64i049zvmnzb1j3i9v28xbg9y-plasticity-25.3.7/lib/Plasticity/resources/app/.webpack/renderer/app_window/index.html
[175159:0206/124348.530889:ERROR:gpu_process_host.cc(957)] GPU process exited unexpectedly: exit_code=133
[175159:0206/124349.098616:ERROR:gpu_process_host.cc(957)] GPU process exited unexpectedly: exit_code=133
[175159:0206/124349.677507:ERROR:gpu_process_host.cc(957)] GPU process exited unexpectedly: exit_code=133
12:43:49.921 › RENDER: Process starting...
12:43:50.189 › RENDER: License validity: true
12:43:50.782 › RENDER: ... Process started
12:43:51.130 › MAIN: Main window loaded
```
And thank you for maintaining this package, I've used this program very regularly for roughly 2 years.

### Steps to reproduce

Open plasticity. The performance is worse for existing projects, but it still has choppy fps and input delay on an empty/new project.

### Expected behaviour

60+ fps, and responsive mouse & keyboard input

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Performance should be reliable on my system - I am using an AMD Ryzen 5800x, 16gb ddr4, and an AMD rx 7800 xt. I'm also using wayland

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260204.00c21e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ih9vmk2a3mrk6vhmibqzji6kjc6parzp-source`

### Notify maintainers

@imadnyc

---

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
GitHub: https://github.com/NixOS/nixpkgs/issues/487729
