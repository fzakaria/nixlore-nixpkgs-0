From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.georss-client: 0.18 -> 0.19
Date: Sun, 23 Nov 2025 17:44:14 +0000
Message-ID: <463829.c3568188152@nixpkgs.nixlore.dev>
In-Reply-To: <463829@nixpkgs.nixlore.dev>
References: <463829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463829#issuecomment-3568188152
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff I'm not sure how to fix this. The broken build is coming as a dependency of a `homeassistant` test (which probably depends on the earlier `xmltodict`):
```
┣━ Dependency Graph:
┃ ┌─ ✔ python3.13-georss-wa-dfes-client-0.4 ⏱ 1s
┃ ├─ ✔ python3.13-georss-qld-bushfire-alert-client-0.8 ⏱ 1s
┃ ├─ ✔ python3.13-georss-generic-client-0.8 ⏱ 1s
┃ ├─ ✔ python3.13-georss-nrcan-earthquakes-client-0.4 ⏱ 1s
┃ ├─ ✔ python3.13-georss-ign-sismologia-client-0.8 ⏱ 2s
┃ │  ┌─ ⏸ python3.13-georss-qld-bushfire-alert-client-0.8 waiting for 1 ⚠
┃ ├─ ⏸ homeassistant-test-qld_bushfire-2025.11.3
┃ │  ┌─ ⏸ python3.13-georss-generic-client-0.8 waiting for 1 ⚠
┃ ├─ ⏸ homeassistant-test-geo_rss_events-2025.11.3
┃ │     ┌─ ⚠ python3.13-georss-client-0.19-unstable-20251121 failed with exit code 1 after ⏱ 0s in pythonRuntimeDepsCheckHook
┃ │  ┌─ ⏸ python3.13-georss-ign-sismologia-client-0.8
┃ ├─ ⏸ homeassistant-test-ign_sismologia-2025.11.3
┃ ├─ ✔ python3.12-georss-ign-sismologia-client-0.8 ⏱ 2s
┃ ⏸ review-shell
```

Notice that `python3.12-georss-ign-sismologia-client-0.8 ` and `python3.13-georss-ign-sismologia-client-0.8` build and pass when built standalone, but fail in the context of a homeassistant test.

Any ideas?
