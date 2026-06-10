From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: fix missing DNSSEC DO bit in authoritative response
Date: Wed, 10 Jun 2026 12:24:41 +0000
Message-ID: <530334.rc3388231527@nixpkgs.nixlore.dev>
In-Reply-To: <530334.patch.adc33d694dce@nixpkgs.nixlore.dev>
References: <530334@nixpkgs.nixlore.dev> <530334.patch.adc33d694dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530334#discussion_r3388231527
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/dnssec-do-bit-fix.patch b/pkgs/by-name/te/technitium-dns-server/dnssec-do-bit-fix.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/DnsServerCore/Dns/ZoneManagers/AuthZoneManager.cs
> ++++ b/DnsServerCore/Dns/ZoneManagers/AuthZoneManager.cs
> +@@ -3536,7 +3536,7 @@ namespace DnsServerCore.Dns.ZoneManagers
> +                     }
> +                 }
> + 
> +-                return new DnsDatagram(request.Identifier, true, DnsOpcode.StandardQuery, true, false, request.RecursionDesired, isRecursionAllowed, false, false, rCode, request.Question, answer, authority, additional, udpPayloadSize: _dnsServer.UdpPayloadSize, options: eDnsOptions);
> ++                return new DnsDatagram(request.Identifier, true, DnsOpcode.StandardQuery, true, false, request.RecursionDesired, isRecursionAllowed, false, false, rCode, request.Question, answer, authority, additional, _dnsServer.UdpPayloadSize, request.DnssecOk ? EDnsHeaderFlags.DNSSEC_OK : EDnsHeaderFlags.None, eDnsOptions);

The patch replaces named arguments (`udpPayloadSize:`, `options:`) with positional arguments for the trailing parameters. This makes the call brittle and harder to review: if the `DnsDatagram` constructor overload/parameter order changes upstream, the patch may still apply/compile but produce incorrect runtime behavior. Prefer keeping named arguments for the trailing EDNS-related parameters (including the newly introduced EDNS header flags argument) so intent and parameter binding remain explicit.
