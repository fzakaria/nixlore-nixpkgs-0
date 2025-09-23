From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grafana: `declarativePlugins` doesn't work with a read-only nix store
Date: Tue, 23 Sep 2025 17:54:47 +0000
Message-ID: <445194.c3325007803@nixpkgs.nixlore.dev>
In-Reply-To: <445194@nixpkgs.nixlore.dev>
References: <445194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445194#issuecomment-3325007803
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this. Yeah I assumed it was supposed to be read-only and something weird was going on the package/upstream end, trying to unpack something, thanks for clarifying that. I have declarativePlugins set to a couple of plugins + a couple of drilldown apps (should probably add them all):
```nix
# ...
  sankey-panel-plugin = pkgs.grafanaPlugins.grafanaPlugin {
    pname = "netsage-sankey-panel";
    version = "1.1.4";
    zipHash = "sha256-z5Np45xdv3zXww+uvmMlN/brRgwT9yCjl+pNpWH7Ky4=";
  };
  network-weathermap-plugin = pkgs.grafanaPlugins.grafanaPlugin {
    pname = "knightss27-weathermap-panel";
    version = "0.4.3";
    zipHash = "sha256-N0jhFKYEgU8dZCJ1txcYg0rr17+FkGJjXjwyq2TSa74=";
  };

# ...
      declarativePlugins =
        [sankey-panel-plugin network-weathermap-plugin]
        ++ (with pkgs.grafanaPlugins; [grafana-lokiexplore-app grafana-metricsdrilldown-app]); 
```
I could live without the custom plugins TBH. So I could remove the option, but in the long term would prevent me from installing any other plugins through nix.

EDIT: RIP syntax highlighting.

> On Sep 23, 2025, at 1:51 AM, Maximilian Bosch ***@***.***> wrote:
>
>
> Ma27
>  left a comment
> (NixOS/nixpkgs#445194)
>  <https://github.com/NixOS/nixpkgs/issues/445194#issuecomment-3323006989>
> I'm using microvm.nix and thus mounting /nix read-only, the declarativePlugins option doesn't seem to work with a read-only store,
>
> I think there's a misunderstanding, the store is under all circumstances read-only. It must never be written to built store-paths (despite some programs try to do so).
>
> So in other words, this looks like a packaging-bug nonetheless.
>
> The problem is that Grafana attempts to install the default drilldown apps. I documented a while ago that you have to install those by yourself in declarativePlugins, but missed that Grafana is actually trying to override this. So I agree it's a bug I should take a look at.
>
> That being said, can you share what's the goal you wanted to achieve? Asking, because I may be able to help you find a workaround in the meantime.
>
> —
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/issues/445194#issuecomment-3323006989>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AABARPCB7SAEHRV4IDAXP4D3UECZFAVCNFSM6AAAAACHE3F3KSVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZTGMRTGAYDMOJYHE>.
> You are receiving this because you authored the thread.
>
