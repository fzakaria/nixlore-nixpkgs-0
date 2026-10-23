From: "fxthiry" <fxthiry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Fri, 23 Oct 2026 09:54:56 +0000
Message-ID: <576266.c6362265687@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6362265687
X-GitHub-Login: fxthiry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mserajnik a data point for #405: I can't reproduce it on a TUXEDO InfinityBook Pro Gen8 (MK1), Linux 7.3.0 + 4.25.0 (same override as above, driver code unpatched), freshly booted.

- Board `PH4PRX1_PH6PRX1`, BIOS N.1.10A08 (2024-01-30), EC 1.26
- i7-13700H, microcode 0x6134, `intel_pstate` active, governor `powersave`
- power-profiles-daemon `balanced`, thermald running; **no fan-control daemon** (no TCC, no tailord), so `tuxedo_io` is loaded but nothing talks to it

My test differs from yours: 4 minutes of pure CPU load on all 20 threads (one `yes > /dev/null` per thread), then 2 minutes idle, then a 5 s single-thread burst, sampling `/proc/cpuinfo` every 10 s.

| | battery (80 %) | USB-C PD 90 W (20 V / 4.5 A, battery charging) |
|---|---|---|
| all-core under load | 2.7–3.0 GHz, max 73 °C | 2.0–2.4 GHz, max 65 °C |
| single-thread burst afterwards | 4.9–5.0 GHz | 4.3–4.7 GHz |
| RAPL PL1/PL2 | 45/45 W | 45/45 W |

The clock always recovered, and the kernel logged nothing. EPP was `balance_power` on battery and `balance_performance` on AC. The kernel's `thermal_throttle` counters stayed at 0, but those don't count EC-asserted PROCHOT, so they don't rule that out. The all-core clock was lower on AC than on battery. The battery was charging at about 34 W at the time, which may explain it, but I haven't looked into it.

So either it's specific to your board/EC, or it needs something my setup doesn't do. The obvious difference is tailord, which you mention driving the fans through `tuxedo_io`. Have you tried reproducing it with tailord stopped?
