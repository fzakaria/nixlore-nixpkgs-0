From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] uhd: 4.9.0.1 -> 4.10.0.0
Date: Wed, 29 Jul 2026 20:09:06 +0000
Message-ID: <547121.c5122922142@nixpkgs.nixlore.dev>
In-Reply-To: <547121@nixpkgs.nixlore.dev>
References: <547121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547121#issuecomment-5122922142
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547121`
Commit: `60f6f88b6af665da3591676e8c7b442fba7502b4`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- haskellPackages.uhd

  :x: 5 packages failed to build:

- gnss-sdr
- openwebrx
- qradiolink
- srsran
- trunk-recorder

  :white_check_mark: 28 packages built:

- abracadabra
- cubicsdr
- dump1090-fa
- dumphfdl
- gnuradio
- gnuradioMinimal
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.osmosdr
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- gr-dect2
- inspectrum
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr-with-plugins
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapysdr-with-plugins
- soapyuhd
- suscan
- uhd
- uhdMinimal
- welle-io

---

Error logs: `x86_64-linux`

gnss-sdr
<pre>  INTERFACE_INCLUDE_DIRECTORIES:

    &quot;GNURADIO_UHD_INCLUDE_DIRS-NOTFOUND&quot;

-- Generating done (0.2s)
CMake Warning:
  Manually-specified variables were not used by the project:

    -DGLOG_LIBRARIES
    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    GFlags_INCLUDE_DIRS
    GFlags_LIBS
    GLOG_INCLUDE_DIR
    PROTOC_EXE
    Protobuf_PROTOC_EXE

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

qradiolink
<pre>src/mumbleclient.cpp:632:24: warning: ignoring return value of &#x27;bool google::protobuf::MessageLite::SerializeToArray(void*, int) const&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  632 |     tm.SerializeToArray(mdata,msize);
      |     ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
/nix/store/ilj7wlw3rh408lv96k7vglxzbb0mhf1d-protobuf-35.1/include/google/protobuf/message_lite.h:967:44: note: declared here
  967 |   PROTOBUF_FUTURE_ADD_EARLY_NODISCARD bool SerializeToArray(void* data,
      |                                            ^~~~~~~~~~~~~~~~
src/mumbleclient.cpp: In member function &#x27;void MumbleClient::processTextMessage(quint8*, quint64)&#x27;:
src/mumbleclient.cpp:639:22: warning: ignoring return value of &#x27;bool google::protobuf::MessageLite::ParseFromArray(const void*, int)&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  639 |     tm.ParseFromArray(message,size);
      |     ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~
/nix/store/ilj7wlw3rh408lv96k7vglxzbb0mhf1d-protobuf-35.1/include/google/protobuf/message_lite.h:891:3: note: declared here
  891 |   ParseFromArray(const void* data, int size);
      |   ^~~~~~~~~~~~~~
src/mumbleclient.cpp: In member function &#x27;void MumbleClient::processUserState(quint8*, quint64)&#x27;:
src/mumbleclient.cpp:361:27: warning: &#x27;s&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
  361 |             s-&gt;channel_id = us.channel_id();
      |             ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~
src/mumbleclient.cpp:345:18: note: &#x27;s&#x27; was declared here
  345 |         Station *s;
      |                  ^</pre>

srsran
<pre>[ 71%] Building CXX object lib/src/asn1/CMakeFiles/rrc_asn1.dir/rrc/ul_dcch_msg.cc.o
[ 71%] Building CXX object lib/src/asn1/CMakeFiles/rrc_asn1.dir/rrc_nbiot.cc.o
[ 71%] Building CXX object lib/src/asn1/CMakeFiles/rrc_asn1.dir/rrc_utils.cc.o
[ 71%] Linking CXX static library libnas_5g_msg.a
[ 71%] Built target nas_5g_msg
[ 71%] Linking CXX static library libsrsgnb_rrc.a
[ 71%] Built target srsgnb_rrc
[ 71%] Linking CXX static library libenb_cfg_parser.a
[ 71%] Built target enb_cfg_parser
[ 71%] Linking CXX static library libric_e2.a
[ 71%] Built target ric_e2
[ 71%] Linking CXX static library librrc_asn1.a
[ 71%] Built target rrc_asn1
[ 72%] Linking CXX static library libngap_nr_asn1.a
[ 72%] Built target ngap_nr_asn1
[ 72%] Linking CXX static library libs1ap_asn1.a
[ 72%] Built target s1ap_asn1
[ 72%] Linking CXX static library librrc_nr_asn1.a
[ 72%] Built target rrc_nr_asn1
make: *** [Makefile:156: all] Error 2</pre>

trunk-recorder
<pre>-- All libraries:
-- Configuring done (1.4s)
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
GNURADIO_UHD_LIBRARIES (ADVANCED)
    linked by target &quot;trunk-recorder&quot; in directory /build/source
    linked by target &quot;openmhz_uploader&quot; in directory /build/source/plugins/openmhz_uploader
    linked by target &quot;broadcastify_uploader&quot; in directory /build/source/plugins/broadcastify_uploader
    linked by target &quot;unit_script&quot; in directory /build/source/plugins/unit_script
    linked by target &quot;rdioscanner_uploader&quot; in directory /build/source/plugins/rdioscanner_uploader

-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
