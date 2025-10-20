From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Mon, 20 Oct 2025 23:41:55 +0000
Message-ID: <452963.c3424130614@nixpkgs.nixlore.dev>
In-Reply-To: <452963@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#issuecomment-3424130614
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I was able to replicate the problem with consistency and it seems to be an issue withe the patch. The problem seems to happen when the nix path of the program changes, for example when the package is updated. This is how  I managed to do it:

(checked out to your PR)
1- build the program
2- it crashes
3- it runs on every execution
4- make any change to the derivation (eg change the version number)
5- build the program
6- it crashes with the same error
7- it runs on every execution
8- goto step 4

Those steps seem to reproduce the problem and so it seems there are issues with the patch.

For reference, this is the relevant log:
```
[20/10/2025 20:30:47.000] [INFO] Loading modules
[20/10/2025 20:30:47.000] [WARN] Module directory /home/rafael/Dev/nix/nixpkgs/@prefix@/lib/sdrpp/plugins does not exist, not loading modules from directory
[20/10/2025 20:30:47.000] [INFO] Initializing Airspy Source (airspy_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'airspy_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing AirspyHF+ Source (airspyhf_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'airspyhf_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing Audio Sink (audio_sink)
[20/10/2025 20:30:47.000] [ERROR] Module 'audio_sink' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing Audio Source (audio_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'audio_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing BladeRF Source (bladerf_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'bladerf_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing File Source (file_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'file_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing FobosSDR Source (fobossdr_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'fobossdr_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing Frequency Manager (frequency_manager)
[20/10/2025 20:30:47.000] [ERROR] Module 'frequency_manager' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing HackRF Source (hackrf_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'hackrf_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing Harogic Source (harogic_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'harogic_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing Hermes Source (hermes_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'hermes_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing HydraSDR Source (hydrasdr_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'hydrasdr_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing LimeSDR Source (limesdr_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'limesdr_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing Network Sink (network_sink)
[20/10/2025 20:30:47.000] [ERROR] Module 'network_sink' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing Network Source (network_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'network_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing PerseusSDR Source (perseus_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'perseus_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing PlutoSDR Source (plutosdr_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'plutosdr_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing RFNM Source (rfnm_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'rfnm_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing RFspace Source (rfspace_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'rfspace_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing RTL-SDR Source (rtl_sdr_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'rtl_sdr_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing RTL-TCP Source (rtl_tcp_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'rtl_tcp_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing Radio (radio)
[20/10/2025 20:30:47.000] [ERROR] Module 'radio' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing Recorder (recorder)
[20/10/2025 20:30:47.000] [ERROR] Module 'recorder' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing Rigctl Server (rigctl_server)
[20/10/2025 20:30:47.000] [ERROR] Module 'rigctl_server' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing SDR++ Server Source (sdrpp_server_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'sdrpp_server_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing SDRplay Source (sdrplay_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'sdrplay_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing Spectran HTTP Source (spectran_http_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'spectran_http_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing SpyServer Source (spyserver_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'spyserver_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Initializing USRP Source (usrp_source)
[20/10/2025 20:30:47.000] [ERROR] Module 'usrp_source' doesn't exist
[20/10/2025 20:30:47.000] [INFO] Loading color maps
[20/10/2025 20:30:47.000] [WARN] Color map directory /home/rafael/Dev/nix/nixpkgs/@prefix@/lib/sdrpp/plugins does not exist, not loading modules from directory
zsh: segmentation fault (core dumped)  ./result/bin/sdrpp
```
