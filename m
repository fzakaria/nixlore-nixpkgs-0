From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ios: patch paths
Date: Thu, 31 Jul 2025 14:09:20 +0000
Message-ID: <429776.c3140128480@nixpkgs.nixlore.dev>
In-Reply-To: <429776@nixpkgs.nixlore.dev>
References: <429776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429776#issuecomment-3140128480
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been frowned upon in the past, as it might fail or not get the correct places. Has this changed? Locally I did substitute w/ the fail flag.

On 31 July 2025 11.19.35 CEST, Acid Bong ***@***.***> wrote:
>@acid-bong commented on this pull request.
>
>
>
>> @@ -0,0 +1,58 @@
>+diff --git a/ios/tunnel/tunnel.go b/ios/tunnel/tunnel.go
>+index a88b551..8ff90a3 100644
>+--- a/ios/tunnel/tunnel.go
>++++ b/ios/tunnel/tunnel.go
>+@@ -189,7 +189,7 @@ func setupTunnelInterface(tunnelInfo tunnelParameters) (io.ReadWriteCloser, erro
>+ 
>+ 	const prefixLength = 64 // TODO: this could be calculated from the netmask provided by the device
>+ 
>+-	setIpAddr := exec.Command("ifconfig", ifce.Name(), "inet6", "add", fmt.Sprintf("%s/%d", tunnelInfo.ClientParameters.Address, prefixLength))
>++	setIpAddr := ***@***.***@/bin/ifconfig", ifce.Name(), "inet6", "add", fmt.Sprintf("%s/%d", tunnelInfo.ClientParameters.Address, prefixLength))
>
>Imho, this can be done with just `substituteInPlace`
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/429776#pullrequestreview-3074623285
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
