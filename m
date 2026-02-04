From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: mark as vulnerable on Darwin
Date: Wed, 04 Feb 2026 16:54:28 +0000
Message-ID: <486721.c3848584677@nixpkgs.nixlore.dev>
In-Reply-To: <486721@nixpkgs.nixlore.dev>
References: <486721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486721#issuecomment-3848584677
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 I encountered the same update error on a Mac running an outdated version of Chrome. Interestingly, after manually installing the latest version from Google and attempting the update again, the script generated some revealing logs:
```

[2748:45707:0204/084027.249680:VERBOSE2:chrome/updater/persisted_data.cc:465] RegisterApp: Registering com.google.Chrome
[2748:45707:0204/084027.249697:VERBOSE2:chrome/updater/persisted_data.cc:467] RegisterApp: app version 144.0.7559.133
[2748:45707:0204/084027.249714:VERBOSE2:components/update_client/update_client.cc:257] SendPing
[2748:45707:0204/084027.249723:VERBOSE2:components/update_client/update_client.cc:143] RunTask
[2748:45707:0204/084027.249923:VERBOSE2:components/update_client/request_sender.cc:95] url: https://update.googleapis.com/service/update2/json
[2748:45707:0204/084027.249933:VERBOSE2:components/update_client/request_sender.cc:104] Sending Omaha request: {"request":{"@os":"mac","@updater":"updater","acceptformat":"crx3,download,puff,run,xz,zucc","apps":[{"appid":"com.google.Chrome","brand":"GGRO","enabled":true,"events":[{"eventresult":1,"eventtype":2,"previousversion":"144.0.7559.133"}],"installdate":-1,"version":"144.0.7559.133"}],"arch":"arm64","dedup":"cr","domainjoined":false,"hw":{"avx":false,"physmemory":8,"sse":false,"sse2":false,"sse3":false,"sse41":false,"sse42":false,"ssse3":false},"ismachine":false,"os":{"arch":"arm64","platform":"Mac OS X","version":"26.0.0"},"prodversion":"143.0.7482.0","protocol":"4.0","requestid":"{REDACTED}","sessionid":"{REDACTED}","updaterversion":"143.0.7482.0"}}
[2748:45707:0204/084027.251283:VERBOSE1:chrome/updater/net/network_fetcher_mac.mm:585] Posting data: {"request":{"@os":"mac","@updater":"updater","acceptformat":"crx3,download,puff,run,xz,zucc","apps":[{"appid":"com.google.Chrome","brand":"GGRO","enabled":true,"events":[{"eventresult":1,"eventtype":2,"previousversion":"144.0.7559.133"}],"installdate":-1,"version":"144.0.7559.133"}],"arch":"arm64","dedup":"cr","domainjoined":false,"hw":{"avx":false,"physmemory":8,"sse":false,"sse2":false,"sse3":false,"sse41":false,"sse42":false,"ssse3":false},"ismachine":false,"os":{"arch":"arm64","platform":"Mac OS X","version":"26.0.0"},"prodversion":"143.0.7482.0","protocol":"4.0","requestid":"{REDACTED}","sessionid":"{REDACTED}","updaterversion":"143.0.7482.0"}}
[2730:45531:0204/084027.272074:VERBOSE1:chrome/updater/ipc/update_service_proxy_posix.cc:405] OnConnected
[2748:45707:0204/084027.272203:VERBOSE1:chrome/updater/update_service_impl_impl.cc:755] RegisterApp
[2748:45707:0204/084027.272221:VERBOSE2:chrome/updater/persisted_data.cc:465] RegisterApp: Registering {44fc7fe2-65ce-487c-93f4-edee46eeaaab}
[2748:45707:0204/084027.272230:VERBOSE2:chrome/updater/persisted_data.cc:467] RegisterApp: app version 143.0.7482.0
[2748:45707:0204/084027.272242:VERBOSE2:components/update_client/update_client.cc:257] SendPing
[2748:45707:0204/084027.272250:VERBOSE2:components/update_client/update_client.cc:143] RunTask
[2748:45707:0204/084027.272300:VERBOSE2:components/update_client/request_sender.cc:95] url: https://update.googleapis.com/service/update2/json
[2748:45707:0204/084027.272307:VERBOSE2:components/update_client/request_sender.cc:104] Sending Omaha request: {"request":{"@os":"mac","@updater":"updater","acceptformat":"crx3,download,puff,run,xz,zucc","apps":[{"appid":"{44fc7fe2-65ce-487c-93f4-edee46eeaaab}","enabled":true,"events":[{"eventresult":1,"eventtype":2,"previousversion":"143.0.7482.0"}],"installdate":-1,"version":"143.0.7482.0"}],"arch":"arm64","dedup":"cr","domainjoined":false,"hw":{"avx":false,"physmemory":8,"sse":false,"sse2":false,"sse3":false,"sse41":false,"sse42":false,"ssse3":false},"ismachine":false,"os":{"arch":"arm64","platform":"Mac OS X","version":"26.0.0"},"prodversion":"143.0.7482.0","protocol":"4.0","requestid":"{REDACTED}","sessionid":"{REDACTED}","updaterversion":"143.0.7482.0"}}
[2748:45707:0204/084027.272399:VERBOSE1:chrome/updater/net/network_fetcher_mac.mm:585] Posting data: {"request":{"@os":"mac","@updater":"updater","acceptformat":"crx3,download,puff,run,xz,zucc","apps":[{"appid":"{44fc7fe2-65ce-487c-93f4-edee46eeaaab}","enabled":true,"events":[{"eventresult":1,"eventtype":2,"previousversion":"143.0.7482.0"}],"installdate":-1,"version":"143.0.7482.0"}],"arch":"arm64","dedup":"cr","domainjoined":false,"hw":{"avx":false,"physmemory":8,"sse":false,"sse2":false,"sse3":false,"sse41":false,"sse42":false,"ssse3":false},"ismachine":false,"os":{"arch":"arm64","platform":"Mac OS X","version":"26.0.0"},"prodversion":"143.0.7482.0","protocol":"4.0","requestid":"{REDACTED}","sessionid":"{REDACTED}","updaterversion":"143.0.7482.0"}}
[2748:45707:0204/084027.485812:VERBOSE1:components/update_client/request_sender.cc:188] Request completed from url: https://update.googleapis.com/service/update2/json
[2748:45707:0204/084027.485874:VERBOSE2:components/update_client/request_sender.cc:136] Omaha response received: )]}'
{"response":{"server":"prod","protocol":"4.0","daystart":{"elapsed_seconds":13229,"elapsed_days":6974},"apps":[{"appid":"com.google.Chrome","status":"ok","events":[{"status":"ok"}]}]}}
```

"protocol":"4.0" and crx3... is that omaha v4? Looks like it is returning crx3 instead of dmg now.

https://chromium.googlesource.com/chromium/src/+/f4b7e04ec3114a76e645dc49ff09adb90643821b/docs/updater/protocol_4.md

Edit:
https://omaha-consulting.com/chromium-updater-omaha-4-tutorial

> As of this writing in February 2026, Google have fully switched to Omaha 4 on macOS and Windows.
