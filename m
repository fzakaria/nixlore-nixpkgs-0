From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ed-odyssey-materials-helper: 3.7.0 -> 3.13.11
Date: Thu, 23 Jul 2026 18:24:54 +0000
Message-ID: <539010.c5061928050@nixpkgs.nixlore.dev>
In-Reply-To: <539010@nixpkgs.nixlore.dev>
References: <539010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539010#issuecomment-5061928050
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a problem with clipboard functionality in this build. It wants to call out to some sort of an external shortlink service, but without the secrets baked in, it throws an unhandled exception trying to do a CNAME lookup for localhost.

I was able to get it to work by just stubbing out the functionality, and I think it makes sense to bundle that into `disable-broken-features.patch`:
```patch
diff --git a/application/src/main/java/nl/jixxed/eliteodysseymaterials/service/shortlink/ShortLinkService.java b/application/src/main/java/nl/jixxed/eliteodysseymaterials/service/shortlink/ShortLinkService.java
index 5c222b85..bbfb3d07 100644
--- a/application/src/main/java/nl/jixxed/eliteodysseymaterials/service/shortlink/ShortLinkService.java
+++ b/application/src/main/java/nl/jixxed/eliteodysseymaterials/service/shortlink/ShortLinkService.java
@@ -28,25 +28,6 @@ public class ShortLinkService {
     private static final ObjectMapper OBJECT_MAPPER = new ObjectMapper();
 
     public static String requestShortLink(String edomhUrl) {
-        ShortLinkRequest shortLinkRequest = new ShortLinkRequest();
-        shortLinkRequest.setUrl(edomhUrl);
-        try {
-            HttpClient httpClient = HttpClientService.getHttpClient();
-            final String data = OBJECT_MAPPER.writeValueAsString(shortLinkRequest);
-            final String domainName = DnsHelper.resolveCname(Secrets.getOrDefault("shortlink.host", "localhost"));
-            final HttpRequest request = HttpRequest.newBuilder()
-                    .uri(URI.create("https://" + domainName + "/api/links"))
-                    .header("User-Agent", VersionService.getUserAgent())
-                    .header("X-API-Key", Secrets.getOrDefault("shortlink.api.key", "none"))
-                    .header("Content-Type", "application/json")
-                    .POST(HttpRequest.BodyPublishers.ofString(data))
-                    .build();
-            final HttpResponse<String> send = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
-            ShortLinkResponse shortLinkResponse = OBJECT_MAPPER.readValue(send.body(), ShortLinkResponse.class);
-            return shortLinkResponse.getShortUrl();
-        } catch (InterruptedException | NamingException | IOException e) {
-            log.error("Error requesting short link for url {}", edomhUrl, e);
-            return edomhUrl;
-        }
+        return edomhUrl;
     }
 }
```
Arguably this is an upstream bug, but I'm not sure how amenable they are to issues filed against source builds.
