From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: drop the write^execute restriction
Date: Sat, 17 Oct 2026 12:35:57 +0000
Message-ID: <575222.c6233947922@nixpkgs.nixlore.dev>
In-Reply-To: <575222@nixpkgs.nixlore.dev>
References: <575222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575222#issuecomment-6233947922
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain how you arrived at the W+X conclusion?

Basically just by the way of an experiment of disabling this property. Seemed most relevant and disabling it gave me some progress (to the next issue which was a crash in igc.)

I just ran an strace as well and got the following stacktrace:

```
15:25:19.521752 mprotect(0x7c470c007000, 16384, PROT_READ|PROT_WRITE|PROT_EXEC) = -1 EACCES (Permission denied)
 > /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/libc.so.6(__mprotect+0xb) [0x127b9b]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/libopenvino.so.2026.4.0() [0xfcd9fb]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/libopenvino.so.2026.4.0() [0xfaab8e]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/libopenvino.so.2026.4.0() [0xfb1b82]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/libopenvino.so.2026.4.0() [0xa015cf]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/libopenvino.so.2026.4.0() [0x9f4ea1]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/libopenvino.so.2026.4.0(_ZN2ov4pass16ConvertPrecision12run_on_modelERKSt10shared_ptrINS_5ModelEE+0x1989) [0x9f77a9]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/libopenvino.so.2026.4.0(_ZN2ov4pass7Manager8run_passERKSt10shared_ptrINS0_8PassBaseEERKS2_INS_5ModelEE+0x1cd) [0x8592dd]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/libopenvino.so.2026.4.0(_ZN2ov4pass7Manager10run_passesERKSt10shared_ptrINS_5ModelEE+0xab1) [0x85a9b1]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/openvino/libopenvino_intel_gpu_plugin.so() [0x39ac19]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/openvino/libopenvino_intel_gpu_plugin.so() [0x7420e3]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/openvino/libopenvino_intel_gpu_plugin.so() [0x74b79d]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/openvino/libopenvino_intel_gpu_plugin.so() [0x74bcda]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/libopenvino.so.2026.4.0(_ZNK2ov7IPlugin13compile_modelERKNSt10filesystem7__cxx114pathERKSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEENS_3AnyESt4lessISC_ESaISt4pairIKSC_SD_EEE+0x1cf) [0x99a72f]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/libopenvino.so.2026.4.0() [0x97746e]
 > /nix/store/cb22ibg02ifg6vavp6b67zl3pscwws9p-openvino-2026.4.0-lib/lib/libopenvino.so.2026.4.0(_ZN2ov4Core13compile_modelERKNSt10filesystem7__cxx114pathERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt3mapISB_NS_3AnyESt4lessISB_ESaISt4pairISC_SF_EEE+0x73) [0x9514d3]
 > /nix/store/a8kgdp47lzw1g34cm3vz8551917w76zy-python3.13-openvino-2026.4.0/lib/python3.13/site-packages/openvino/_pyopenvino.cpython-313-x86_64-linux-gnu.so() [0x16c178]
 > /nix/store/a8kgdp47lzw1g34cm3vz8551917w76zy-python3.13-openvino-2026.4.0/lib/python3.13/site-packages/openvino/_pyopenvino.cpython-313-x86_64-linux-gnu.so() [0x134f54]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(cfunction_vectorcall_FASTCALL_KEYWORDS+0x4e) [0x1c394e]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(_PyObject_VectorcallTstate.lto_priv.3.constprop.1+0x40) [0x1f65f0]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x1fa3) [0x3baf73]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(_PyObject_VectorcallDictTstate+0x111) [0x1f6741]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(slot_tp_init+0x1fa) [0x1f6a2a]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(type_call+0xb6) [0x1db686]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(_PyObject_MakeTpCall+0x1a5) [0x1f64a5]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x2895) [0x3bb865]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(_PyObject_VectorcallDictTstate+0x64) [0x1f6694]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(slot_tp_init+0x1fa) [0x1f6a2a]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(type_call+0xb6) [0x1db686]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(_PyObject_MakeTpCall+0x1a5) [0x1f64a5]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x1fa3) [0x3baf73]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(_PyObject_VectorcallDictTstate+0x111) [0x1f6741]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(slot_tp_init+0x1fa) [0x1f6a2a]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(type_call+0xb6) [0x1db686]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(_PyObject_MakeTpCall+0x1a5) [0x1f64a5]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x2895) [0x3bb865]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(PyEval_EvalCode+0x157) [0x3c9b67]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(run_eval_code_obj+0x133) [0x3d0063]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(run_mod+0x17e) [0x3e7a2e]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/libpython3.13.so.1.0(Py_RunMain+0x7db) [0x42fc1b]
 > /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/libc.so.6(__libc_start_call_main+0x80) [0x2b390]
 > /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/libc.so.6(__libc_start_main@@GLIBC_2.34+0x87) [0x2b4a7]
 > /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/bin/python3.13(_start+0x24) [0x1084]
15:25:19.767579 +++ exited with 1 +++
```

That said, I can't seem to find the exact place in source where this is happening.

---

Updated the PR to only add exception for openvino as you've suggested.
