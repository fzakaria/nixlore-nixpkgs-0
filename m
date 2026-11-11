From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.107.79 -> 0.107.80
Date: Wed, 11 Nov 2026 04:17:44 +0000
Message-ID: <585101.r5853795315@nixpkgs.nixlore.dev>
In-Reply-To: <585101@nixpkgs.nixlore.dev>
References: <585101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585101#pullrequestreview-5853795315
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] FOD hashes verified
- [ ] package builds (aarch64-darwin)

Yeah probably needs local networking. 

```
adguardhome> --- FAIL: TestCheckPort (0.00s)
adguardhome>     --- FAIL: TestCheckPort/tcp_bound (0.00s)
adguardhome>         net_internal_test.go:161:
adguardhome>                    Error Trace:    /nix/var/nix/builds/nix-71730-632217999/source/internal/aghnet/net_internal_test.go:161
adguardhome>                    Error:          Received unexpected error:
adguardhome>                                    listen tcp 127.0.0.1:0: bind: operation not permitted
adguardhome>                    Test:           TestCheckPort/tcp_bound
adguardhome>     --- FAIL: TestCheckPort/udp_bound (0.00s)
adguardhome>         net_internal_test.go:177:
adguardhome>                    Error Trace:    /nix/var/nix/builds/nix-71730-632217999/source/internal/aghnet/net_internal_test.go:177
adguardhome>                    Error:          Received unexpected error:
adguardhome>                                    listen udp 127.0.0.1:0: bind: operation not permitted
adguardhome>                    Test:           TestCheckPort/udp_bound
adguardhome>     --- FAIL: TestCheckPort/can_bind (0.00s)
adguardhome>         net_internal_test.go:198:
adguardhome>                    Error Trace:    /nix/var/nix/builds/nix-71730-632217999/source/internal/aghnet/net_internal_test.go:198
adguardhome>                    Error:          Received unexpected error:
adguardhome>                                    listen udp 0.0.0.0:0: bind: operation not permitted
adguardhome>                    Test:           TestCheckPort/can_bind
adguardhome> --- FAIL: TestIsAddrInUse (0.00s)
adguardhome>     --- FAIL: TestIsAddrInUse/addr_in_use (0.00s)
adguardhome>         net_internal_test.go:260:
adguardhome>                    Error Trace:    /nix/var/nix/builds/nix-71730-632217999/source/internal/aghnet/net_internal_test.go:260
adguardhome>                    Error:          Received unexpected error:
adguardhome>                                    listen tcp 0.0.0.0:0: bind: operation not permitted
adguardhome>                    Test:           TestIsAddrInUse/addr_in_use
adguardhome> FAIL
adguardhome> FAIL       github.com/AdguardTeam/AdGuardHome/internal/aghnet      0.177s
adguardhome> FAIL
```
