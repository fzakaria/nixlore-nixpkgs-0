From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/komga: Fails to resolve DNS inside service
Date: Fri, 17 Oct 2025 02:58:28 +0000
Message-ID: <452799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452799
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Komga's service created through the module fails to resolve DNS inside the service, I presume because of the systemd jail or some other restrictions.

I would assume Komga typically doesn't need outside connectivity and this is only made apparent once you setup something like OpenID Connect.

I have an IPv6-only host that is the target of such configuration, and I can see the logs being spammed with "no such host". I've confirmed the host resolves correctly over v6 and I've discussed in their channel that IPv6 name resolution shouldn't be a problem as it's handled by the JVM, which leads to believe that the packaging might the issue.

I've also checked that even adding the host to `/etc/hosts` is not enough to make it resolve, again, probably due to the systemd jails.

The same version ran with Podman works correctly, with the same configuration.

### Steps to reproduce

Here's an example Komga configuration (ideally the host would resolve, doesn't need to be a proper provider, it would fail obviously but not because of DNS):
``` yaml
spring:
    security:
        oauth2:
            client:
                registration:
                    authentik:
                        provider: authentik
                        client-id: anything
                        client-secret: anything
                        client-name: authentik
                        scope: openid,email,profile
                        authorization-grant-type: authorization_code
                        redirect-uri: '{baseUrl}/{action}/oauth2/code/{registrationId}'
                provider:
                    authentik:
                        user-name-attribute: preferred_username
                        issuer-uri: https://<HOST_HERE>/application/o/komga
logging:
    level:
        org:
            springframework:
                security: DEBUG
```
Replace `<HOST_HERE>` with any host, If for some reason it resolves, I would try a host that only has a AAAA record (if you don't have one, you could try `ipv6.google.com`).

### Expected behaviour

Komga should resolve DNS properly

### Screenshots

_No response_

### Relevant log output
```console
Oct 16 19:48:20 svc-mga01 komga[9956]:         ... 52 common frames omitted
Oct 16 19:48:20 svc-mga01 komga[9956]: Caused by: java.net.UnknownHostException: auth.<REDACTED>
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/sun.nio.ch.NioSocketImpl.connect(NioSocketImpl.java:567) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/java.net.SocksSocketImpl.connect(SocksSocketImpl.java:327) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/java.net.Socket.connect(Socket.java:760) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/sun.security.ssl.SSLSocketImpl.connect(SSLSocketImpl.java:304) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/sun.net.NetworkClient.doConnect(NetworkClient.java:178) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/sun.net.www.http.HttpClient.openServer(HttpClient.java:531) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/sun.net.www.http.HttpClient.openServer(HttpClient.java:636) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/sun.net.www.protocol.https.HttpsClient.<init>(HttpsClient.java:264) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/sun.net.www.protocol.https.HttpsClient.New(HttpsClient.java:377) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/sun.net.www.protocol.https.AbstractDelegateHttpsURLConnection.getNewHttpClient(AbstractDelegateHttpsURLConnection.java:193) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/sun.net.www.protocol.http.HttpURLConnection.plainConnect0(HttpURLConnection.java:1243) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/sun.net.www.protocol.http.HttpURLConnection.plainConnect(HttpURLConnection.java:1129) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/sun.net.www.protocol.https.AbstractDelegateHttpsURLConnection.connect(AbstractDelegateHttpsURLConnection.java:179) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at java.base/sun.net.www.protocol.https.HttpsURLConnectionImpl.connect(HttpsURLConnectionImpl.java:141) ~[na:na]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at org.springframework.http.client.SimpleClientHttpRequest.executeInternal(SimpleClientHttpRequest.java:79) ~[spring-web-6.2.0.jar!/:6.2.0]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at org.springframework.http.client.AbstractStreamingClientHttpRequest.executeInternal(AbstractStreamingClientHttpRequest.java:71) ~[spring-web-6.2.0.jar!/:6.2.0]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at org.springframework.http.client.AbstractClientHttpRequest.execute(AbstractClientHttpRequest.java:81) ~[spring-web-6.2.0.jar!/:6.2.0]
Oct 16 19:48:20 svc-mga01 komga[9956]:         at org.springframework.web.client.RestTemplate.doExecute(RestTemplate.java:900) ~[spring-web-6.2.0.jar!/:6.2.0]
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1, NixOS, 25.05 (Warbler), 25.05.20251014.a493e93`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/sfhcagdaki7lkd8kdwxjd2yhd639nn6a-lix-2.93.3/share`
 - nixpkgs: `/nix/store/znhfiza0p3jc6p24nxbkp2npwsviw8nc-source`

### Notify maintainers

@govanify
@tebriel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452799
