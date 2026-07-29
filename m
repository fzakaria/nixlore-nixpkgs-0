From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] uhd: 4.9.0.1 -> 4.10.0.0
Date: Wed, 29 Jul 2026 18:07:36 +0000
Message-ID: <547121.c5121726770@nixpkgs.nixlore.dev>
In-Reply-To: <547121@nixpkgs.nixlore.dev>
References: <547121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547121#issuecomment-5121726770
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547121`
Commit: `d59b8e626a3d3c4da9a39a3b0b982939432ff933`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- haskellPackages.uhd

  :x: 26 packages failed to build:

- abracadabra
- cubicsdr
- dump1090-fa
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- gr-dect2
- openwebrx
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapysdr-with-plugins
- soapyuhd
- srsran
- suscan
- trunk-recorder
- welle-io

  :white_check_mark: 7 packages built:

- gnuradioMinimal
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- inspectrum
- uhd
- uhdMinimal

---

soapyuhd
<pre>  616 |             tr = uhd::tune_request_t(frequency, boost::lexical_cast&lt;double&gt;(args.at(&quot;OFFSET&quot;)));
      |                                                                     ^~~~~~
/build/source/SoapyUHDDevice.cpp:622:37: error: &#x27;lexical_cast&#x27; is not a member of &#x27;boost&#x27;
  622 |                 tr.rf_freq = boost::lexical_cast&lt;double&gt;(args.at(&quot;RF&quot;));
      |                                     ^~~~~~~~~~~~
/build/source/SoapyUHDDevice.cpp:622:50: error: expected primary-expression before &#x27;double&#x27;
  622 |                 tr.rf_freq = boost::lexical_cast&lt;double&gt;(args.at(&quot;RF&quot;));
      |                                                  ^~~~~~
/build/source/SoapyUHDDevice.cpp:634:38: error: &#x27;lexical_cast&#x27; is not a member of &#x27;boost&#x27;
  634 |                 tr.dsp_freq = boost::lexical_cast&lt;double&gt;(args.at(&quot;BB&quot;));
      |                                      ^~~~~~~~~~~~
/build/source/SoapyUHDDevice.cpp:634:51: error: expected primary-expression before &#x27;double&#x27;
  634 |                 tr.dsp_freq = boost::lexical_cast&lt;double&gt;(args.at(&quot;BB&quot;));
      |                                                   ^~~~~~
make[2]: *** [CMakeFiles/uhdSupport.dir/build.make:79: CMakeFiles/uhdSupport.dir/SoapyUHDDevice.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:91: CMakeFiles/uhdSupport.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/soapySupport.dir/build.make:79: CMakeFiles/soapySupport.dir/UHDSoapyDevice.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/soapySupport.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
