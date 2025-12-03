From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sdrpp: core dump during start
Date: Wed, 03 Dec 2025 21:27:31 +0000
Message-ID: <467610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467610
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I start sdrpp, it starts up with the splash screen and immediately after core dumps (SIGSEGV) and closes.

The log shows a lot of errors about plugins nor being loaded and has suspicios paths that contain the term `@prefix@` which - to me - seems like a missed replace somewhere.  

I use wayland and sway. The error about the icon is probably related to that but I suppose it's not critical.

I have seen and read #340299 - which is a stale issue for an older version of sdrpp that is supposedly ixed. My error messages are different and the startup of the software seems to fail later in my case. While they might be related I guess this is a different problem.

### Steps to reproduce

* `nix-shell -p sdrpp`
* `sdrpp`

### Expected behaviour

the application should start up normally

### Screenshots

_No response_

### Relevant log output

```console
[03/12/2025 22:19:32.000] [INFO] SDR++ v1.2.1-unstable-2025-10-09
[03/12/2025 22:19:32.000] [INFO] Loading config
[03/12/2025 22:19:32.000] [INFO] Using OpenGL 3.0
[03/12/2025 22:19:33.000] [ERROR] Glfw Error 65548: Wayland: The platform does not support setting the window icon
[03/12/2025 22:19:33.000] [INFO] Loading icons
[03/12/2025 22:19:33.000] [INFO] Loading band plans
[03/12/2025 22:19:33.000] [INFO] Loading band plans color table
[03/12/2025 22:19:33.000] [INFO] Loading modules
[03/12/2025 22:19:33.000] [WARN] Module directory /home/julia/@prefix@/lib/sdrpp/plugins does not exist, not loading modules from directory
[03/12/2025 22:19:33.000] [INFO] Initializing Airspy Source (airspy_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'airspy_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing AirspyHF+ Source (airspyhf_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'airspyhf_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing Audio Sink (audio_sink)
[03/12/2025 22:19:33.000] [ERROR] Module 'audio_sink' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing Audio Source (audio_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'audio_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing BladeRF Source (bladerf_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'bladerf_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing File Source (file_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'file_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing FobosSDR Source (fobossdr_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'fobossdr_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing Frequency Manager (frequency_manager)
[03/12/2025 22:19:33.000] [ERROR] Module 'frequency_manager' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing HackRF Source (hackrf_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'hackrf_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing Harogic Source (harogic_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'harogic_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing Hermes Source (hermes_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'hermes_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing HydraSDR Source (hydrasdr_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'hydrasdr_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing LimeSDR Source (limesdr_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'limesdr_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing Network Sink (network_sink)
[03/12/2025 22:19:33.000] [ERROR] Module 'network_sink' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing Network Source (network_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'network_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing PerseusSDR Source (perseus_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'perseus_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing PlutoSDR Source (plutosdr_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'plutosdr_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing RFNM Source (rfnm_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'rfnm_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing RFspace Source (rfspace_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'rfspace_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing RTL-SDR Source (rtl_sdr_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'rtl_sdr_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing RTL-TCP Source (rtl_tcp_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'rtl_tcp_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing Radio (radio)
[03/12/2025 22:19:33.000] [ERROR] Module 'radio' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing Recorder (recorder)
[03/12/2025 22:19:33.000] [ERROR] Module 'recorder' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing Rigctl Server (rigctl_server)
[03/12/2025 22:19:33.000] [ERROR] Module 'rigctl_server' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing SDR++ Server Source (sdrpp_server_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'sdrpp_server_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing SDRplay Source (sdrplay_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'sdrplay_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing Spectran HTTP Source (spectran_http_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'spectran_http_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing SpyServer Source (spyserver_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'spyserver_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Initializing USRP Source (usrp_source)
[03/12/2025 22:19:33.000] [ERROR] Module 'usrp_source' doesn't exist
[03/12/2025 22:19:33.000] [INFO] Loading color maps
[03/12/2025 22:19:33.000] [WARN] Color map directory /home/julia/@prefix@/lib/sdrpp/plugins does not exist, not loading modules from directory
[1]    1152109 segmentation fault (core dumped)  sdrpp
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 26.05 (Yarara), 26.05pre904649.2d293cbfa5a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/xn5slfzwmyz3811qzw2k38n59cyvf7dv-nixos/nixos`

### Notify maintainers

@sikmir @zaninime

---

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467610
