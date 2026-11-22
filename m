From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-lancache-prefill: 3.6.1 -> 3.7.2
Date: Sun, 22 Nov 2026 23:16:15 +0000
Message-ID: <591226.r6015052108@nixpkgs.nixlore.dev>
In-Reply-To: <591226@nixpkgs.nixlore.dev>
References: <591226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591226#pullrequestreview-6015052108
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works on `x86_64-linux`. Tested it against a patched version that works without having a lan cache deployed.

```patch
--- a/SteamPrefill/Handlers/DownloadHandler.cs
+++ b/SteamPrefill/Handlers/DownloadHandler.cs
@@ -25,7 +25,7 @@
         {
             if (_lancacheAddress == null)
             {
-                _lancacheAddress = await LancacheIpResolver.ResolveLancacheIpAsync(_ansiConsole, AppConfig.SteamTriggerDomain);
+                _lancacheAddress = await Task.FromResult("");
             }
         }

@@ -153,7 +153,7 @@

                         try
                         {
-                            var url = $"http://{_lancacheAddress}/depot/{request.DepotId}/chunk/{request.ChunkId}";
+                            var url = $"http://{cdnServer.Host}/depot/{request.DepotId}/chunk/{request.ChunkId}";
                             if (forceRecache)
                             {
                                 url += "?nocache=1";
@@ -223,7 +223,7 @@
                         // nocache=1 forces the Lancache to consult the upstream CDN instead of serving a previously cached
                         // chunk.  Without it, an already-cached probe chunk would return 200 and mask a CDN that actually
                         // 403s this depot upstream, causing those 403s to surface later during the bulk download instead.
-                        var url = $"http://{_lancacheAddress}/depot/{probe.DepotId}/chunk/{probe.ChunkId}?nocache=1";
+                        var url = $"http://{server.Host}/depot/{probe.DepotId}/chunk/{probe.ChunkId}?nocache=1";
                         using var requestMessage = new HttpRequestMessage(HttpMethod.Get, url);
                         requestMessage.Headers.Host = server.Host;
                         // Only the response status matters for the probe, so request a single byte rather than transferring
```

Reviewed-by: rhoriguchi <rhoriguchi@users.noreply.github.com>
