From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: enable neon for aarch64
Date: Mon, 02 Feb 2026 17:58:55 +0000
Message-ID: <484649.c3836791549@nixpkgs.nixlore.dev>
In-Reply-To: <484649@nixpkgs.nixlore.dev>
References: <484649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484649#issuecomment-3836791549
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbisi thanks for your reply! I have run your program on several arm64 devices, here's the result:

---

on Huawei Kunpeng 920 (8 cores):

without neon

```
FFT size = 10485760, iterations = 50
Avg time: 0.986110 s
GFLOP/s: 1.24
```

with neon

```
FFT size = 10485760, iterations = 50
Avg time: 0.874081 s
GFLOP/s: 1.40
```

---

on Radxa Dragon Q6A (Qualcomm QCS6490):

without neon:

```
FFT size = 10485760, iterations = 50
Avg time: 0.745638 s
GFLOP/s: 1.64
```

with neon:

```
FFT size = 10485760, iterations = 50
Avg time: 0.710450 s
GFLOP/s: 1.72
```

---

on Xperia 1 V (Qualcomm 8gen2)

without neon:

```
FFT size = 10485760, iterations = 50
Avg time: 0.309994 s
GFLOP/s: 3.94
```

with neon:

```
FFT size = 10485760, iterations = 50
Avg time: 0.288047 s
GFLOP/s: 4.24
```

---

on Radxa Orion O6 (CIX P1):

without neon:

```
FFT size = 10485760, iterations = 50
Avg time: 0.587674 s
GFLOP/s: 2.08
```

with neon:

```
FFT size = 10485760, iterations = 50
Avg time: 0.610490 s
GFLOP/s: 2.00
```
