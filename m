From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: Dashboard styles are destroyed after a server restart
Date: Thu, 06 Nov 2025 19:48:39 +0000
Message-ID: <458494.c3499132337@nixpkgs.nixlore.dev>
In-Reply-To: <458494@nixpkgs.nixlore.dev>
References: <458494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458494#issuecomment-3499132337
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to confirm, all your dashboard configuration is via the service's nix options, right?

Yes, of course. I used this config (I omit the services since I have a lot and they are working even after a reboot):
```nix
    services.homepage-dashboard = {
      enable = true;
      allowedHosts = "192.168.200.32:${toString config.services.homepage-dashboard.listenPort}";
      listenPort = 3000;
      environmentFile = "${config.age.secrets.homepage-env-file.path}";
      proxmox = {
        url = "<removed>";
        token = "{{HOMEPAGE_VAR_PROXMOX_TOKEN}}";
        secret = "{{HOMEPAGE_VAR_PROXMOX_SECRET}}";
      };
      customCSS = ''
        /* https://github.com/gethomepage/homepage/discussions/2671 */
        @media(min-width: 500px) {
          .services-list.flex.flex-col {
              display: grid !important;
              grid-template-columns: repeat(2, 1fr);
              gap: 0.5rem;
          }
          
          .services-list.flex.flex-col .service {
              grid-column: span 2;
          }
          
          .services-list.flex.flex-col .service > div {
              height: 100%;
          }
          
          .services-list.flex.flex-col .service > .mb-2 {
              margin-bottom: 0 !important;
          }
          
          .services-list.flex.flex-col #col-small.service {
              grid-column: span 1;
          }
        }
      '';
      settings = {
        background = {
          image = "/images/background.jpg"; # via overlay
          opacity = 50; # 0-100
        };
        cardBlur = "sm"; # sm, "", md, xl... see https://tailwindcss.com/docs/backdrop-blur
        useEqualHeights = true;
        title = "Dashboard";
        headerStyle = "clean";
        language = "de";
        statusStyle = "dot";
        quicklaunch = {
          searchDescriptions = true;
          hideInternetSearch = true;
          showSearchSuggestions = true;
          hideVisitURL = true;
          provider = "duckduckgo"; # google, duckduckgo, bing, baidu, brave or custom
        };
        layout = [
          {
            Medien = {
              style = "row";
              columns = 3;
            };
          }
          {
            Services = {};
          }
          {
            Netzwerk = {};
          }
          {
            NZB = {
              style = "row";
              columns = 4;
            };
          }
          {
            IoT = {
              style = "row";
              columns = 3;
            };
          }
          {
            Kalender = {};
          }
          {
            Webseiten = {
              style = "row";
              columns = 2;
            };
          }
          {
            Temporaer = { };
          }
          {
            Links = {
              style = "row";
              columns = 2;
              header = false;
            };
          }
        ];
      };
      bookmarks = [
        {
          Links = [
            {
              "Vaultwarden Admin" = [
                {
                  abbr = "VA";
                  href = "<removed>";
                }
              ];
            }
            {
              "Firefly III Importer" = [
                {
                  abbr = "FFI";
                  href = "<removed>";
                }
              ];
            }
            {
              AdminNeo = [
                {
                  abbr = "NEO";
                  href = "<removed>";
                }
              ];
            }
            {
              "Zahlenliste generieren" = [
                {
                  abbr = "ZA";
                  href = "https://rechneronline.de/zahlenliste";
                }
              ];
            }
          ];
        }
      ];
    };
```
> Do you observe anything in the logs about the cache when you restart?

No. That is the crazy detail. When I use `systemctl cat hamepage-dashboard` and look in the linked conf files, this are ok. They doesn't change or something. I also looked in the cache dir, it's always empty.
