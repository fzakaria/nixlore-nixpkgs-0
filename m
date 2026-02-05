From: "indiv0" <indiv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate 0.17.0-beta2
Date: Thu, 05 Feb 2026 03:45:00 +0000
Message-ID: <483174.c3850902059@nixpkgs.nixlore.dev>
In-Reply-To: <483174@nixpkgs.nixlore.dev>
References: <483174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483174#issuecomment-3850902059
X-GitHub-Login: indiv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that it's broken under `withFullProtoBuf`:

```
onnxruntime> 8/8 Test #1: onnxruntime_test_all ....................   Passed   76.12 sec
onnxruntime> 
onnxruntime> 88% tests passed, 1 tests failed out of 8
onnxruntime> 
onnxruntime> Total Test time (real) =  76.13 sec
onnxruntime> 
onnxruntime> The following tests FAILED:
onnxruntime>      8 - onnxruntime_ep_graph_test (Subprocess aborted)
onnxruntime> Errors while running CTest
onnxruntime> make: *** [Makefile:71: test] Error 8
error: build of '/nix/store/07qcnsxc57dgg19qcl92lg7w1q0hp1af-onnxruntime-1.23.2.drv' on 'ssh-ng://lab-ca-kvm-02' failed: Cannot build '/nix/store/07qcnsxc57dgg19qcl92lg7w1q0hp1af-onnxruntime-1.23.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ihbvba3vqiyrq4ak9mf2x85fcisp3s9z-onnxruntime-1.23.2-dist
         /nix/store/kzb27qhyx120y11y37qjkm21jv0869mv-onnxruntime-1.23.2-dev
         /nix/store/pnsyrc3vn6bvncv9h8wa4zmyalr5clx3-onnxruntime-1.23.2
         /nix/store/zqg9dfa1hl4s0sq3v1h617ahs9lymv2h-onnxruntime-1.23.2-debug
       Last 25 log lines:
       > F0000 00:00:1770262701.468869   11819 descriptor.cc:2518] Check failed: GeneratedDatabase()->Add(encoded_file_descriptor, size)
       > *** Check failure stack trace: ***
       >     @     0x7ffff629eef8  absl::lts_20250814::log_internal::LogMessage::SendToLog()
       >     @     0x7ffff694728a  google::protobuf::DescriptorPool::InternalAddGeneratedFile()
       >     @     0x7ffff6a3a02b  google::protobuf::internal::AddDescriptors()
       >     @     0x7ffff6a3a013  google::protobuf::internal::AddDescriptors()
       >     @     0x555555864ba0  _sub_I_00102_1.1
       >     @     0x7ffff63153b4  __libc_start_main@GLIBC_2.2.5
       >     @     0x555555866b15  _start
       >
       > 3/8 Test #6: onnxruntime_customopregistration_test ...   Passed    0.62 sec
       > 4/8 Test #3: onnx_test_pytorch_operator ..............   Passed    0.78 sec
       > 5/8 Test #2: onnx_test_pytorch_converted .............   Passed    0.79 sec
       > 6/8 Test #5: onnxruntime_global_thread_pools_test ....   Passed    1.25 sec
       > 7/8 Test #4: onnxruntime_shared_lib_test .............   Passed    1.46 sec
       > 8/8 Test #1: onnxruntime_test_all ....................   Passed   76.12 sec
       >
       > 88% tests passed, 1 tests failed out of 8
       >
       > Total Test time (real) =  76.13 sec
       >
       > The following tests FAILED:
       >      8 - onnxruntime_ep_graph_test (Subprocess aborted)
       > Errors while running CTest
       > make: *** [Makefile:71: test] Error 8
       For full logs, run:
         nix log /nix/store/07qcnsxc57dgg19qcl92lg7w1q0hp1af-onnxruntime-1.23.2.drv
error: Cannot build '/nix/store/07qcnsxc57dgg19qcl92lg7w1q0hp1af-onnxruntime-1.23.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ihbvba3vqiyrq4ak9mf2x85fcisp3s9z-onnxruntime-1.23.2-dist
         /nix/store/kzb27qhyx120y11y37qjkm21jv0869mv-onnxruntime-1.23.2-dev
         /nix/store/pnsyrc3vn6bvncv9h8wa4zmyalr5clx3-onnxruntime-1.23.2
         /nix/store/zqg9dfa1hl4s0sq3v1h617ahs9lymv2h-onnxruntime-1.23.2-debug
error: Cannot build '/nix/store/dbvwhjykj16bxwg10aaclclfdnim95wy-python3.13-onnxruntime-1.23.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fmxcsdci5ymjiipnvh73dflj9dfdl6d3-python3.13-onnxruntime-1.23.2
         /nix/store/m3lywn5ma9ylbd42p2xkb7f7h6l9mr12-python3.13-onnxruntime-1.23.2-dist
error: Cannot build '/nix/store/s5hvhfnm7da0wl1d0wbsh6yk5szqdhvd-frigate-0.17.0-beta2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r1apj98ibg3s2h68panfw26i82b8cghb-frigate-0.17.0-beta2
```
