From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: 4.3.0 -> 4.3.1
Date: Tue, 02 Jun 2026 20:02:05 +0000
Message-ID: <523395.c4606553605@nixpkgs.nixlore.dev>
In-Reply-To: <523395@nixpkgs.nixlore.dev>
References: <523395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523395#issuecomment-4606553605
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the delay.

---

A `coolercontrol.coolercontrold` test failure during my first 2 system rebuild attempt. Took a third run with no other builds running in parallel to pass:

```
failures:

---- repositories::hwmon::hwmon_repo::coalescer_tests::fast_device_no_added_latency stdout ----

thread 'repositories::hwmon::hwmon_repo::coalescer_tests::fast_device_no_added_latency' (13217) panicked at daemon/src/repositories/hwmon/hwmon_repo.rs:3816:13:
average end-to-end 87.057509ms regressed past 5 ms over 200 iterations


failures:
    repositories::hwmon::hwmon_repo::coalescer_tests::fast_device_no_added_latency

test result: FAILED. 1088 passed; 1 failed; 1 ignored; 0 measured; 0 filtered out; finished in 33.27s
```

Would be nice to have any tests that expect a certain performance from the build machine (minimum, average difference, whatever) be optional. Whether it's opt-in or opt-out doesn't really matter, as long as we can build with them turned off in Nixpkgs.

Build-time performance might be sub-optimal on end-user systems when they're doing tons of local builds, or if the machine is weak/old (doesn't apply to this package, but I have a 21yo PowerMac G5 that I build stuff on for POWER support, and that thing is nowhere close to my workstation performance-wise).
It might temporarily drop if another build is quite heavy / misbehaving (builds using Qt6 running 100% CPU usage loads during certain resource generation/transformation steps regardless of build settings comes to mind), or due to other kind of resource contention (IO or memory pressure).
