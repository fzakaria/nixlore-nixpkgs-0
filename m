From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] speedtest-ookla-exporter: init at 1.1.4 + nixos/prometheus-exporters: init speedtest-ookla-exporter
Date: Sat, 25 Jul 2026 14:40:21 +0000
Message-ID: <467982.c5078891205@nixpkgs.nixlore.dev>
In-Reply-To: <467982@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982#issuecomment-5078891205
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although https://github.com/caarlos0/speedtest-exporter/ still works, it was archived earlier this month. And the corresponding dashboard (https://grafana.com/grafana/dashboards/14187-speedtest/) no longer works with the latest Grafana (version 13.0 in NixOS 26.05). (That's how I came here, because I'm looking for a working speedtest exporter + dashboard.)
>
> There is a speedtest-exporter currently available in NixOS (https://github.com/podocarp/speedtest_exporter/), but it has some issues:

Due to the issues with https://github.com/podocarp/speedtest_exporter and the corresponding dashboard, I rolled back to caarlos0' speedtest-exporter on my NixOS systems, and fixed the [dashboard](https://grafana.com/grafana/dashboards/14187-speedtest/) locally with a bit of jq:

```
jq '
    # Add info about the datasource template variable, like the other
    # dashboards. This is used by pkgs.my.lib.mkGrafanaDashboard to merge
    # in the datasource UID.
    .__inputs = [{
        name: "DS_PROMETHEUS",
        label: "prometheus",
        description: "",
        type: "datasource",
        pluginId: "prometheus",
        pluginName: "Prometheus"
    }]

    # Patch in the datasource template pattern specified above.
    | walk(
        if type == "object" and .datasource.uid == "prometheus"
        then
            .datasource = .datasource + {uid: "''${DS_PROMETHEUS}"}
        end
    )
' ./input_dashboard.json
```
