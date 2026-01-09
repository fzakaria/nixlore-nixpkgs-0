From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: windows 10/11 compatibility
Date: Fri, 09 Jan 2026 03:54:07 +0000
Message-ID: <476695.c3726983821@nixpkgs.nixlore.dev>
In-Reply-To: <476695@nixpkgs.nixlore.dev>
References: <476695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476695#issuecomment-3726983821
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see https://learn.microsoft.com/en-us/answers/questions/5535551/windows-11-unable-to-form-wi-fi-7-connection-using has some insightful context.

Oh wow. I did not find that page, but it sounds very similar.

> Even if the BE230 advertises PMF as capable, unless it's set to “Required”, Windows won’t allow 802.11be under WPA2.

Which seems to be what is happening here.

> My wifi-fu is weak, but it sounds like that might be suggesting that Windows 11 requires at least: WPA3 || PMF || Wifi < 7. Can you share your `services.hostapd` to see why Windows 11 clients might be unable to connect?

Sure. Here is what windows 11 refuses to associate with:
```nix
    hostapd = {
      enable = true;
      radios = {
        wlp4s0 = {
          countryCode = "CA";
          band = "5g";
          channel = 52;
          networks.wlp4s0 = {
            ssid = "blaarg";
            authentication.saePasswordsFile = config.sops.secrets.blaarg.path;
            authentication.enableRecommendedPairwiseCiphers = true;
          };
          settings = {
            rrm_neighbor_report = true;
            rrm_beacon_report = true;
            bss_load_update_period = 50;
            chan_util_avg_period = 600;
            # VHT center channel (chan + 6)
            he_oper_centr_freq_seg0_idx = 58;
            vht_oper_centr_freq_seg0_idx = 58;
          };
          wifi4 = {
            enable = true; # slow
            capabilities = ["LDPC" "HT40-" "HT40" "HT40+" "GF" "SHORT-GI-20" "SHORT-GI-40"];
          };
          wifi5 = {
            enable = true; # slow
            capabilities = ["MAX-MPDU-7991" "SU-BEAMFORMEE" "SU-BEAMFORMER" "RXLDPC" "SHORT-GI-160" "SHORT-GI-80" "MAX-A-MPDU-LEN-EXP3" "RX-ANTENNA-PATTERN" "TX-ANTENNA-PATTERN" "TX-STBC-2BY1" "RX-STBC-1" "MU-BEAMFORMER" "MU-BEAMFORMEE"];
            operatingChannelWidth = "80";
          };
          wifi6 = {
            enable = true;
            singleUserBeamformer = true;
            singleUserBeamformee = true;
            multiUserBeamformer = true;
            operatingChannelWidth = "80";
          };
          wifi7.enable=false;
        };
      };
    };
```
Making this change makes it so the win11 machines will associate.
```nix
    hostapd = {
      # ...
      radios = {
          # ... 
          networks.wlp4s0 = {
            settings.ieee80211w = 2;
          };
```
