From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] speedtest-ookla-exporter: init at 1.1.4 + nixos/prometheus-exporters: init speedtest-ookla-exporter
Date: Sat, 25 Jul 2026 12:53:35 +0000
Message-ID: <467982.c5078551796@nixpkgs.nixlore.dev>
In-Reply-To: <467982@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982#issuecomment-5078551796
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I wonder what we should do with this PR / the speedtest-exporter situation in NixOS.

Although https://github.com/caarlos0/speedtest-exporter/ still works, it was archived earlier this month. And the corresponding dashboard (https://grafana.com/grafana/dashboards/14187-speedtest/) no longer works with the latest Grafana (version 13.0 in NixOS 26.05). (That's how I came here, because I'm looking for a working speedtest exporter + dashboard.)

There is a speedtest-exporter currently available in NixOS (https://github.com/podocarp/speedtest_exporter/), but it has some issues:

* The upstream project has disabled issues, so I don't know where to contact them about the software (ping @podocarp).
* The suggested dashboard (https://grafana.com/grafana/dashboards/14336-speedtest/) only partly works with modern Grafana -- the ISP query variable doesn't get populated, due to JSON datasource schema being a string instead of object with "type" and "uid" fields, so the Throughput and Latency graphs are not drawn, unless you manually type in an ISP value.
* Even with the ISP query value fixed, I find the UX to be poor -- I just want to see a graph of upload and download speeds; I don't want to manually flip through multiple ISPs and visually piece together the graph segments to build a mental picture of a continuous graph...
* The dashboard confusingly shows Mb/s when it's really MB/s (or MiB/s?). (I prefer network speeds to be in mega*bits* per second, but at least be consistent.)
* MAJOR: The exporter leaks memory and OOMs on my system about once a day (extrapolated).

What do you think? Can we as a community fix https://github.com/podocarp/speedtest_exporter/ (and the dashboard), or should we switch to something else?

I came across https://github.com/heathcliff26/speedtest-exporter, and it suggests this dashboard (https://grafana.com/grafana/dashboards/20115-speedtest-dashboard/), which looks good and was updated in 2025-12-11 (much more recent than the other dashboards). I haven't tested it though.
