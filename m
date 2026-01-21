From: "YvesStraten" <YvesStraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Wed, 21 Jan 2026 09:58:14 +0000
Message-ID: <480355.c3777191315@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3777191315
X-GitHub-Login: YvesStraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uh, interesting, what do your logs look like? Do you get the same error as I have?

Here are the logs. My config is available [here](https://github.com/YvesStraten/dotfiles/tree/vivobook-config). I could not push yet, as me not being on eduroam prevents me from pushing anything to my repos.

```
jan 21 10:56:39 nixos wpa_supplicant[2311]: wlo1: SME: Trying to authenticate with 00:fc:ba:7b:c7:c0 (SSID='eduroam' freq=2437 MHz)
jan 21 10:56:39 nixos kernel: wlo1: authenticate with 00:fc:ba:7b:c7:c0 (local address=98:bd:80:34:6f:43)
jan 21 10:56:39 nixos kernel: wlo1: send auth to 00:fc:ba:7b:c7:c0 (try 1/3)
jan 21 10:56:39 nixos wpa_supplicant[2311]: wlo1: Trying to associate with 00:fc:ba:7b:c7:c0 (SSID='eduroam' freq=2437 MHz)
jan 21 10:56:39 nixos kernel: wlo1: authenticated
jan 21 10:56:39 nixos kernel: wlo1: associate with 00:fc:ba:7b:c7:c0 (try 1/3)
jan 21 10:56:39 nixos kernel: wlo1: RX AssocResp from 00:fc:ba:7b:c7:c0 (capab=0x1411 status=0 aid=1)
jan 21 10:56:39 nixos wpa_supplicant[2311]: wlo1: Associated with 00:fc:ba:7b:c7:c0
jan 21 10:56:39 nixos wpa_supplicant[2311]: wlo1: CTRL-EVENT-EAP-STARTED EAP authentication started
jan 21 10:56:39 nixos kernel: wlo1: associated
jan 21 10:56:39 nixos wpa_supplicant[2311]: wlo1: CTRL-EVENT-SUBNET-STATUS-UPDATE status=0
jan 21 10:56:39 nixos wpa_supplicant[2311]: wlo1: CTRL-EVENT-EAP-PROPOSED-METHOD vendor=0 method=25
jan 21 10:56:39 nixos wpa_supplicant[2311]: wlo1: CTRL-EVENT-EAP-METHOD EAP vendor 0 method 25 (PEAP) selected
jan 21 10:56:40 nixos wpa_supplicant[2311]: wlo1: CTRL-EVENT-EAP-PEER-CERT depth=1 subject='/C=SE/ST=Kronoberg/O=LNU/OU=IT/CN=Linnaeus University/emailAddress=os-infrait@lnu.se' hash=3c153e6c1c33c0ce5f9ef5a42bdd56429ac3959ae827ea41ab7cd27d824e4867
jan 21 10:56:40 nixos wpa_supplicant[2311]: wlo1: CTRL-EVENT-EAP-PEER-CERT depth=0 subject='/C=SE/ST=Kronoberg/L=Vaxjo/O=LNU/CN=eduroam.lnu.se' hash=e12e06ef6509a67a9ee46cb16e56c2a45d6c7c2b113e0ac16ed3f3b8f98b1337
jan 21 10:56:40 nixos wpa_supplicant[2311]: wlo1: CTRL-EVENT-EAP-PEER-ALT depth=0 DNS:eduroam.lnu.se
jan 21 10:56:40 nixos wpa_supplicant[2311]: TLS: Certificate verification failed, error 2 (unable to get issuer certificate) depth 1 for '/C=SE/ST=Kronoberg/O=LNU/OU=IT/CN=Linnaeus University/emailAddress=os-infrait@lnu.se'
jan 21 10:56:40 nixos wpa_supplicant[2311]: wlo1: CTRL-EVENT-EAP-TLS-CERT-ERROR reason=1 depth=1 subject='/C=SE/ST=Kronoberg/O=LNU/OU=IT/CN=Linnaeus University/emailAddress=os-infrait@lnu.se' err='unable to get issuer certificate'
jan 21 10:56:40 nixos wpa_supplicant[2311]: SSL: SSL3 alert: write (local SSL3 detected an error):fatal:unknown CA
jan 21 10:56:40 nixos wpa_supplicant[2311]: OpenSSL: openssl_handshake - SSL_connect error:0A000086:SSL routines::certificate verify failed
jan 21 10:56:40 nixos wpa_supplicant[2311]: wlo1: CTRL-EVENT-EAP-FAILURE EAP authentication failed
jan 21 10:56:40 nixos kernel: wlo1: deauthenticated from 00:fc:ba:7b:c7:c0 (Reason: 23=IEEE8021X_FAILED)
jan 21 10:56:40 nixos wpa_supplicant[2311]: wlo1: CTRL-EVENT-DISCONNECTED bssid=00:fc:ba:7b:c7:c0 reason=23
jan 21 10:56:40 nixos wpa_supplicant[2311]: wlo1: CTRL-EVENT-SSID-TEMP-DISABLED id=0 ssid="eduroam" auth_failures=1 duration=10 reason=AUTH_FAILED
jan 21 10:56:40 nixos wpa_supplicant[2311]: wlo1: Added BSSID 00:fc:ba:7b:c7:c0 into ignore list, ignoring for 10 seconds
jan 21 10:56:40 nixos wpa_supplicant[2311]: wlo1: BSSID 00:fc:ba:7b:c7:c0 ignore list count incremented to 2, ignoring for 10 seconds
```
