From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 6479 -> 6670
Date: Sun, 21 Sep 2025 21:40:16 +0000
Message-ID: <445014.c3316280256@nixpkgs.nixlore.dev>
In-Reply-To: <445014@nixpkgs.nixlore.dev>
References: <445014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445014#issuecomment-3316280256
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova yes I think it's something about my builder, which is a generic KVM builder.

In `dmesg`:

```
traps: clang++[28173] trap invalid opcode ip:7fffefb74f23 sp:7fffffff66e0 error:0 in libLLVM-18git.so[2373f23,7fffef9a0000+35c1000]
```

```
$ cat /proc/cpuinfo | grep 'model' | tail -n 2
model		: 6
model name	: Common KVM processor
```

```
cat /proc/cpuinfo | grep 'flags' | tail -n 1
flags		: fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush mmx fxsr sse sse2 ht syscall nx lm rep_good nopl cpuid extd_apicid tsc_known_freq pni cx16 x2apic hypervisor lahf_lm cmp_legacy 3dnowprefetch vmmcall
```

Are there some specific requirements for RoCm builders?
