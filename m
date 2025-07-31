From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ios: patch paths
Date: Thu, 31 Jul 2025 09:19:14 +0000
Message-ID: <429776.rc2244831821@nixpkgs.nixlore.dev>
In-Reply-To: <429776@nixpkgs.nixlore.dev>
References: <429776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429776#discussion_r2244831821
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-ios/fix-paths.patch b/pkgs/by-name/go/go-ios/fix-paths.patch
> @@ -0,0 +1,58 @@
> [...]
> +--- a/ios/tunnel/tunnel.go
> ++++ b/ios/tunnel/tunnel.go
> +@@ -189,7 +189,7 @@ func setupTunnelInterface(tunnelInfo tunnelParameters) (io.ReadWriteCloser, erro
> + 
> + 	const prefixLength = 64 // TODO: this could be calculated from the netmask provided by the device
> + 
> +-	setIpAddr := exec.Command("ifconfig", ifce.Name(), "inet6", "add", fmt.Sprintf("%s/%d", tunnelInfo.ClientParameters.Address, prefixLength))
> ++	setIpAddr := exec.Command("@net-tools@/bin/ifconfig", ifce.Name(), "inet6", "add", fmt.Sprintf("%s/%d", tunnelInfo.ClientParameters.Address, prefixLength))

Imho, this can be done with just `substituteInPlace`
