From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.115.0 -> 4.134.0
Date: Thu, 10 Sep 2026 17:49:51 +0000
Message-ID: <556473.c5623020140@nixpkgs.nixlore.dev>
In-Reply-To: <556473@nixpkgs.nixlore.dev>
References: <556473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556473#issuecomment-5623020140
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds The original x86_64 failure was an HTTP/2 error fetching the npm dependency @microsoft/mxc-sdk, which prevented the VM test from running. The retry now passes, including the HTTP check. I also ran the NixOS test locally at df85876f6688 with KVM, and it passed.

The aarch64 retry timed out waiting for the guest shell. Its log shows KVM was unavailable and QEMU fell back to TCG:
https://logs.ofborg.org/logfile/nixos/nixpkgs.556473/e22fc835-c69c-47e9-ab14-46935eb3d797

The previous merged update (#486785) also had an aarch64 VM test timeout with missing KVM and no guest shell connection:
https://logs.ofborg.org/logfile/nixos/nixpkgs.486785/2d9b73e8-6691-4125-b1d4-d56cf87acf30

This looks like an existing ARM CI issue. Would you consider this sufficient to proceed, or should we find an aarch64 builder with working KVM to verify?
