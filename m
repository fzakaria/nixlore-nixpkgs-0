From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libks: Enable tests, adopt by NGI team
Date: Tue, 21 Oct 2025 09:50:36 +0000
Message-ID: <451960.c3425698242@nixpkgs.nixlore.dev>
In-Reply-To: <451960@nixpkgs.nixlore.dev>
References: <451960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451960#issuecomment-3425698242
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's a log from [community aarch64 build box](https://nix-community.org/community-builders/): [libks-2.0.7.log](https://github.com/user-attachments/files/22990769/libks-2.0.7.log)

```
1150 ok 206
1151  [DEBUG] 14:38:24 #000004D2                      ks_thread.c:491   __ks_thread_create_ex                            Allocating new thread, current active and attached count: 200, current active and detatched      count: 0
1152 ok 207
1153  [DEBUG] 14:38:24 #000004D2                      ks_thread.c:491   __ks_thread_create_ex                            Allocating new thread, current active and attached count: 201, current active and detatched      count: 0
1154 ok -1431269631
1155  [DEBUG] 14:38:24 #000004D2                      ks_thread.c:491   __ks_thread_create_ex                            Allocating new thread, current active and attached count: 202, current active and detatched      count: 0
1156 ok -1431269630 # TODO ^HHªªªª
1157  [DEBUG] 14:38:24 #000004D2                      ks_thread.c:491   __ks_thread_create_ex                            Allocating new thread, current active and attached count: 203, current active and detatched      count: 0
1158 ok -1431269629 # TODO ^HHªªªª
```

Seems like something's going wrong in the test framework itself - note the `ok` numbers changing into huge negative numbers, and this nonsense `TODO` string. On my machine the `ok` numbers only go up to 165, so maybe it has an issue specifically the community runner (the amount of threads it spins up is equal to a multitude of the system's core count, maybe it's just more than upstream ever tested with).

I really can't replicate this on my ARM system... Will disable that test I guess.
