From: "th3voic3" <th3voic3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: homepage-dashboard (kubernetes connection)
Date: Mon, 27 Oct 2025 08:55:31 +0000
Message-ID: <451567.c3450146414@nixpkgs.nixlore.dev>
In-Reply-To: <451567@nixpkgs.nixlore.dev>
References: <451567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451567#issuecomment-3450146414
X-GitHub-Login: th3voic3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

below is what I had tried. In addition I tried to enable one of the kubernetes options.
After getting nowhere with this I setup the homepage helm chart:
https://github.com/jameswynn/helm-charts/tree/main/charts/homepage
and there everything worked just fine. I think homepage relies on the service account and ingress for this functionality, which makes me question wether or not it's worth it to implement this in the NixOS module. Since helm charts are also declarative it might be worth it to just use the chart if one wants kubernetes support.

```
services.homepage-dashboard = {
      enable = true;
      #package = package;
      environmentFile = config.age.secrets.homepageenv.path;
      allowedHosts = "...";
      listenPort = 3001;
      openFirewall = true;
      docker = {
        my-server = {
          host = "127.0.0.1";
          port = "2375";
        };
      };
...
      {
              Speedtest = {
                icon = "mdi-speedometer";
                href = "https://speedtest.XXX.XXX";
                siteMonitor = "https://speedtest.XXX.XXX";
                description = "Scheduled Speedtests";
                widget = {
                  type = "speedtest";
                  url = "https://speedtest.XXX.XXX";
                };
                app = "speedtest-tracker";
                namespace = "speedtest-tracker";
              };
            }
```
See the "app" and "namespace" settings above.
