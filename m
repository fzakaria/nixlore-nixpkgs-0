From: "psmedianator" <psmedianator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmbusmeters: init at 3.0.0
Date: Sun, 30 Aug 2026 03:20:47 +0000
Message-ID: <470414.c5466441131@nixpkgs.nixlore.dev>
In-Reply-To: <470414@nixpkgs.nixlore.dev>
References: <470414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470414#issuecomment-5466441131
X-GitHub-Login: psmedianator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @prauscher, thanks for applying similar changes that i suggested in `rtl_wmbus` package.

In `rtl_wmbus` I said that I had to disable tests to fix compilation for me. Seems like I have mistaken that with this package, sorry for that. After more careful reading nixpkgs manual now I understand why was `doInstallCheck` enabled in `rtl_wmbus`. Combined with `versionCheckHook` it executes compiled binary with `--version` or `--help` arguments and checks if `version` is present in the output. I think it should be enabled and optionally we can also set `versionCheckProgramArg` to `-v`, because that's the correct argument for `rtl_wmbus` to print version (it will also print version in output even if command is not correct but it does return non-zero exit code, with `-v` it returns zero exit code - success). But that's bit of off-topic and this should be resolved later in new pr, because it's not related with this. I can also do that pr myself. https://github.com/NixOS/nixpkgs/blob/706796ef34d576013b62d551adb34e5e8dd6e2fe/doc/hooks/versionCheckHook.section.md?plain=1#L1-L38 Now going back to `wmbusmeters`, I did run `nixpkgs-review` on your pr and `checkPhase` fails with message `You have to install jq! Try: sudo apt install jq`. My guess is that `checkInputs` needs to be replaced with `nativeCheckInputs` which will make this inputs accessible on `$PATH`. https://github.com/NixOS/nixpkgs/blob/27dfaeb80f67dc32d6482971b188ba10e369742c/doc/stdenv/stdenv.chapter.md?plain=1#L887-L893 You are also using `fetchgit` and comment above suggests that it's needed because `fetchFromGitHub` does not support `leaveDotGit`. I have checked manual and it looks like it does support that variable so I think we can safely use it here. `rtl_wmbus` is also using `fetchFromGitHub` with `leaveDotGit`. https://github.com/NixOS/nixpkgs/blob/27dfaeb80f67dc32d6482971b188ba10e369742c/doc/build-helpers/fetchers.chapter.md?plain=1#L864-L877 Once again I'm really sorry for my mistake with disabling tests in `rtl_wmbus`. I did my setup months ago and I forgot that it was needed to fix compilation for `wmbusmeters`, not for `rtl_wmbus`. Build logs below, click to expand.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470414`
Commit: `b88aa56bf41bf0628cb5555c0111f8a6e0303625`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- wmbusmeters

---

wmbusmeters
<pre>| grep -v &#x27;wmbusmeters version&#x27; \
| grep -v &#x27;```&#x27; &gt;&gt; build/short_manual.h
echo &#x27;)MANUAL&quot;;&#x27; &gt;&gt; build/short_manual.h
./scripts/generate_authors.sh build/authors.h
g++ -Os -g -DFUZZING=false -fPIC -std=c++11 -Wall -Werror=format-security -Wno-unused-function -Ibuild src/main.cc -c -E &gt; build/main.o.src
g++ -Os -g -DFUZZING=false -fPIC -std=c++11 -Wall -Werror=format-security -Wno-unused-function -Ibuild src/main.cc -MMD -c -o build/main.o
g++ -o build/wmbusmeters.g build/address.o build/aes.o build/aescmac.o build/bus.o build/cmdline.o build/config.o build/drivers.o build/dvparser.o build/formula.o build/mbus_rawtty.o build/metermanager.o build/meters.o build/manufacturer_specificities.o build/printer.o build/rtlsdr.o build/serial.o build/shell.o build/sha256.o build/threads.o build/translatebits.o build/util.o build/units.o build/wmbus.o build/wmbus_amb8465.o build/wmbus_im871a.o build/wmbus_iu891a.o build/wmbus_cul.o build/wmbus_rtlwmbus.o build/wmbus_rtl433.o build/wmbus_simulator.o build/wmbus_rawtty.o build/wmbus_rc1180.o build/wmbus_utils.o build/xmq.o build/lora_iu880b.o  build/driver_abbb23.o build/driver_aerius.o build/driver_amiplus.o build/driver_apator08.o build/driver_apator162.o build/driver_apator172.o build/driver_apatoreitn.o build/driver_apatorna1.o build/driver_auto.o build/driver_aventieshca.o build/driver_aventieswm.o build/driver_bfw240radio.o build/driver_c5isf.o build/driver_cma12w.o build/driver_compact5.o build/driver_dme_07.o build/driver_dynamic.o build/driver_ebzwmbe.o build/driver_ehzp.o build/driver_ei6500.o build/driver_elf.o build/driver_em24.o build/driver_emerlin868.o build/driver_enercal.o build/driver_engelmann-faw.o build/driver_esyswm.o build/driver_eurisii.o build/driver_ev200.o build/driver_evo868.o build/driver_fhkvdataiii.o build/driver_fhkvdataiv.o build/driver_flowiq2200.o build/driver_gransystems.o build/driver_gwfwater.o build/driver_hcae2.o build/driver_hydrocalm3.o build/driver_hydroclima.o build/driver_hydrodigit.o build/driver_hydrus.o build/driver_iem3000.o build/driver_itron.o build/driver_iwmtx5.o build/driver_izar.o build/driver_kamheat.o build/driver_lansendw.o build/driver_lansenpu.o build/driver_lansenrp.o build/driver_lansensm.o build/driver_lansenth.o build/driver_lse_07_17.o build/driver_lse_08.o build/driver_microclima.o build/driver_minomess.o build/driver_mkradio3.o build/driver_mkradio3a.o build/driver_mkradio4.o build/driver_mkradio4a.o build/driver_multical21.o build/driver_munia.o build/driver_nemo.o build/driver_omnipower.o build/driver_piigth.o build/driver_pollucomf.o build/driver_q400.o build/driver_qcaloric.o build/driver_qheat.o build/driver_qheat_55_us.o build/driver_qsmoke.o build/driver_qualcosonic.o build/driver_qwater.o build/driver_rfmamb.o build/driver_rfmtx1.o build/driver_sharky.o build/driver_sharky774.o build/driver_sontex868.o build/driver_supercom587.o build/driver_topaseskr.o build/driver_tsd2.o build/driver_ultraheat.o build/driver_ultrimis.o build/driver_unismart.o build/driver_unknown.o build/driver_vario411.o build/driver_vario451.o build/driver_vario451mid.o build/driver_waterstarm.o build/driver_watertech.o build/driver_weh_07.o build/driver_wme5.o build/main.o  -lrtlsdr -lxml2 -lusb-1.0 -lpthread
cp build/wmbusmeters.g build/wmbusmeters
cp build/wmbusmeters build/wmbusmeters.g; strip build/wmbusmeters
cp build/wmbusmeters build/wmbusmetersd
g++ -Os -g -DFUZZING=false -fPIC -std=c++11 -Wall -Werror=format-security -Wno-unused-function -Ibuild src/testinternals.cc -c -E &gt; build/testinternals.o.src
g++ -Os -g -DFUZZING=false -fPIC -std=c++11 -Wall -Werror=format-security -Wno-unused-function -Ibuild src/testinternals.cc -MMD -c -o build/testinternals.o
g++ -o build/testinternals build/address.o build/aes.o build/aescmac.o build/bus.o build/cmdline.o build/config.o build/drivers.o build/dvparser.o build/formula.o build/mbus_rawtty.o build/metermanager.o build/meters.o build/manufacturer_specificities.o build/printer.o build/rtlsdr.o build/serial.o build/shell.o build/sha256.o build/threads.o build/translatebits.o build/util.o build/units.o build/wmbus.o build/wmbus_amb8465.o build/wmbus_im871a.o build/wmbus_iu891a.o build/wmbus_cul.o build/wmbus_rtlwmbus.o build/wmbus_rtl433.o build/wmbus_simulator.o build/wmbus_rawtty.o build/wmbus_rc1180.o build/wmbus_utils.o build/xmq.o build/lora_iu880b.o  build/driver_abbb23.o build/driver_aerius.o build/driver_amiplus.o build/driver_apator08.o build/driver_apator162.o build/driver_apator172.o build/driver_apatoreitn.o build/driver_apatorna1.o build/driver_auto.o build/driver_aventieshca.o build/driver_aventieswm.o build/driver_bfw240radio.o build/driver_c5isf.o build/driver_cma12w.o build/driver_compact5.o build/driver_dme_07.o build/driver_dynamic.o build/driver_ebzwmbe.o build/driver_ehzp.o build/driver_ei6500.o build/driver_elf.o build/driver_em24.o build/driver_emerlin868.o build/driver_enercal.o build/driver_engelmann-faw.o build/driver_esyswm.o build/driver_eurisii.o build/driver_ev200.o build/driver_evo868.o build/driver_fhkvdataiii.o build/driver_fhkvdataiv.o build/driver_flowiq2200.o build/driver_gransystems.o build/driver_gwfwater.o build/driver_hcae2.o build/driver_hydrocalm3.o build/driver_hydroclima.o build/driver_hydrodigit.o build/driver_hydrus.o build/driver_iem3000.o build/driver_itron.o build/driver_iwmtx5.o build/driver_izar.o build/driver_kamheat.o build/driver_lansendw.o build/driver_lansenpu.o build/driver_lansenrp.o build/driver_lansensm.o build/driver_lansenth.o build/driver_lse_07_17.o build/driver_lse_08.o build/driver_microclima.o build/driver_minomess.o build/driver_mkradio3.o build/driver_mkradio3a.o build/driver_mkradio4.o build/driver_mkradio4a.o build/driver_multical21.o build/driver_munia.o build/driver_nemo.o build/driver_omnipower.o build/driver_piigth.o build/driver_pollucomf.o build/driver_q400.o build/driver_qcaloric.o build/driver_qheat.o build/driver_qheat_55_us.o build/driver_qsmoke.o build/driver_qualcosonic.o build/driver_qwater.o build/driver_rfmamb.o build/driver_rfmtx1.o build/driver_sharky.o build/driver_sharky774.o build/driver_sontex868.o build/driver_supercom587.o build/driver_topaseskr.o build/driver_tsd2.o build/driver_ultraheat.o build/driver_ultrimis.o build/driver_unismart.o build/driver_unknown.o build/driver_vario411.o build/driver_vario451.o build/driver_vario451mid.o build/driver_waterstarm.o build/driver_watertech.o build/driver_weh_07.o build/driver_wme5.o build/testinternals.o  -lrtlsdr -lxml2 -lusb-1.0 -lpthread
buildPhase completed in 17 minutes 33 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
check flags: SHELL=/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash TAG=1.19.0 BRANCH= CHANGES= VERBOSE=y test
Building 1.19.0
You have to install jq! Try: sudo apt install jq
make: *** [Makefile:330: test] Error 1</pre>
</details>
