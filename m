From: "Shiven0504" <Shiven0504@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: set kexec-path meson option
Date: Tue, 10 Mar 2026 18:14:42 +0000
Message-ID: <498170.c4033472417@nixpkgs.nixlore.dev>
In-Reply-To: <498170@nixpkgs.nixlore.dev>
References: <498170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498170#issuecomment-4033472417
X-GitHub-Login: Shiven0504
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hii @flokli , after looking at shutdown.c more closely, i've noticed when `execl(KEXEC, "-e")` fails it falls through to `reboot(RB_KEXEC)` which works totally fine since `prepare-kexec` already loaded the kernel. So `systemctl kexec` does work in practice, the test passes because of that fallback.
                                                                                                                                           
  That being said, setting the path is still the right thing to do because it avoids the unnecessary fallback and the debug error, and it's consistent with how we handle `kmod-path`, `loadkeys-path` etc. But I should fix the PR description since it overstates the issue. Do let me know if there are some changes to be made!
