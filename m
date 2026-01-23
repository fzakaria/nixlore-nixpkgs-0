From: "dhwisema" <dhwisema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Fri, 23 Jan 2026 01:24:54 +0000
Message-ID: <480355.c3787682245@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3787682245
X-GitHub-Login: dhwisema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I and other students at my university are also having issues with eduroam though our errors look different
>
> Error: Connection activation failed: Secrets were required, but not provided Hint: use 'journalctl -xe NM_CONNECTION=6c25e4bd-c36e-4bf6-80cb-62cab1da0d1a + NM_DEVICE=wlp6s0' to get more details.
>
> output of ournalctl -xe NM_CONNECTION=6c25e4bd-c36e-4bf6-80cb-62cab1da0d1a + NM_DEVICE=wlp6s0
>
> ```
> Jan 22 19:53:03 Beau NetworkManager[1465]: <warn>  [1769129583.4447] device (wlp6s0): no secrets: No agents were available for this request.
> Jan 22 19:53:03 Beau NetworkManager[1465]: <warn>  [1769129583.4600] device (wlp6s0): Activation: failed for connection 'eduroam [63cdaa00]'
> Jan 22 20:00:51 Beau NetworkManager[1465]: <warn>  [1769130051.5073] device (wlp6s0): Deactivation failed: GDBus.Error:fi.w1.wpa_supplicant1.NotConnected: This interface is not connected
> Jan 22 20:00:53 Beau NetworkManager[1465]: <warn>  [1769130053.4961] device (wlp6s0): Deactivation failed: GDBus.Error:fi.w1.wpa_supplicant1.NotConnected: This interface is not connected
> Jan 22 20:00:55 Beau NetworkManager[1465]: <warn>  [1769130055.5114] device (wlp6s0): Deactivation failed: GDBus.Error:fi.w1.wpa_supplicant1.NotConnected: This interface is not connected
> Jan 22 20:00:59 Beau NetworkManager[1465]: <warn>  [1769130059.5379] device (wlp6s0): Deactivation failed: GDBus.Error:fi.w1.wpa_supplicant1.NotConnected: This interface is not connected
> Jan 22 20:01:01 Beau NetworkManager[1465]: <warn>  [1769130061.5547] device (wlp6s0): Deactivation failed: GDBus.Error:fi.w1.wpa_supplicant1.NotConnected: This interface is not connected
> Jan 22 20:01:03 Beau NetworkManager[1465]: <warn>  [1769130063.5713] device (wlp6s0): Deactivation failed: GDBus.Error:fi.w1.wpa_supplicant1.NotConnected: This interface is not connected
> Jan 22 20:01:05 Beau NetworkManager[1465]: <warn>  [1769130065.5866] device (wlp6s0): Deactivation failed: GDBus.Error:fi.w1.wpa_supplicant1.NotConnected: This interface is not connected
> Jan 22 20:01:07 Beau NetworkManager[1465]: <warn>  [1769130067.6025] device (wlp6s0): Deactivation failed: GDBus.Error:fi.w1.wpa_supplicant1.NotConnected: This interface is not connected
> Jan 22 20:01:09 Beau NetworkManager[1465]: <warn>  [1769130069.6187] device (wlp6s0): Deactivation failed: GDBus.Error:fi.w1.wpa_supplicant1.NotConnected: This interface is not connected
> Jan 22 20:01:11 Beau NetworkManager[1465]: <warn>  [1769130071.6339] device (wlp6s0): Deactivation failed: GDBus.Error:fi.w1.wpa_supplicant1.NotConnected: This interface is not connected
> Jan 22 20:01:13 Beau NetworkManager[1465]: <warn>  [1769130073.6498] device (wlp6s0): Deactivation failed: GDBus.Error:fi.w1.wpa_supplicant1.NotConnected: This interface is not connected
> Jan 22 20:01:15 Beau NetworkManager[1465]: <warn>  [1769130075.6668] device (wlp6s0): Deactivation failed: GDBus.Error:fi.w1.wpa_supplicant1.NotConnected: This interface is not connected
> Jan 22 20:01:41 Beau NetworkManager[1465]: <warn>  [1769130101.1847] device (wlp6s0): Activation: (wifi) association took too long
> Jan 22 20:01:41 Beau NetworkManager[1465]: <warn>  [1769130101.1849] device (wlp6s0): Activation: (wifi) asking for new secrets
> Jan 22 20:02:06 Beau NetworkManager[1465]: <warn>  [1769130126.1847] device (wlp6s0): Activation: (wifi) association took too long
> Jan 22 20:02:06 Beau NetworkManager[1465]: <warn>  [1769130126.1848] device (wlp6s0): Activation: (wifi) asking for new secrets
> Jan 22 20:02:31 Beau NetworkManager[1465]: <warn>  [1769130151.1847] device (wlp6s0): Activation: (wifi) association took too long
> Jan 22 20:02:31 Beau NetworkManager[1465]: <warn>  [1769130151.2042] device (wlp6s0): Activation: failed for connection 'eduroam [6c25e4bd]'
> Jan 22 20:09:24 Beau NetworkManager[1465]: <warn>  [1769130564.4118] device (wlp6s0): Deactivation failed: GDBus.Error:fi.w1.wpa_supplicant1.NotConnected: This interface is not connected
> Jan 22 20:09:54 Beau NetworkManager[1465]: <warn>  [1769130594.1848] device (wlp6s0): Activation: (wifi) association took too long
> Jan 22 20:09:54 Beau NetworkManager[1465]: <warn>  [1769130594.1849] device (wlp6s0): Activation: (wifi) asking for new secrets
> Jan 22 20:10:19 Beau NetworkManager[1465]: <warn>  [1769130619.1847] device (wlp6s0): Activation: (wifi) association took too long
> Jan 22 20:10:19 Beau NetworkManager[1465]: <warn>  [1769130619.1848] device (wlp6s0): Activation: (wifi) asking for new secrets
> Jan 22 20:10:44 Beau NetworkManager[1465]: <warn>  [1769130644.1847] device (wlp6s0): Activation: (wifi) association took too long
> Jan 22 20:10:44 Beau NetworkManager[1465]: <warn>  [1769130644.2062] device (wlp6s0): Activation: failed for connection 'eduroam [6c25e4bd]'
> ```
>
> my output of `journalctl --unit wpa_supplicant --since "10 minutes ago"`
>
> ```
> Jan 22 20:09:57 Beau wpa_supplicant[940]: OpenSSL: tls_connection_ca_cert - Failed to load root certificates error:80000002:system library::No such file or directory
> Jan 22 20:09:57 Beau wpa_supplicant[940]: OpenSSL: pending error: error:10000080:BIO routines::no such file
> Jan 22 20:09:57 Beau wpa_supplicant[940]: OpenSSL: pending error: error:05880020:x509 certificate routines::BIO lib
> Jan 22 20:09:57 Beau wpa_supplicant[940]: OpenSSL: tls_load_ca_der - Failed load CA in DER format error:80000002:system library::No such file or directory
> Jan 22 20:09:57 Beau wpa_supplicant[940]: OpenSSL: pending error: error:10080002:BIO routines::system lib
> Jan 22 20:09:57 Beau wpa_supplicant[940]: OpenSSL: pending error: error:05880020:x509 certificate routines::BIO lib
> Jan 22 20:09:57 Beau wpa_supplicant[940]: TLS: Failed to set TLS connection parameters
> Jan 22 20:09:57 Beau wpa_supplicant[940]: EAP-TLS: Failed to initialize SSL.
> Jan 22 20:09:57 Beau wpa_supplicant[940]: wlp6s0: EAP: Failed to initialize EAP method: vendor 0 method 13 (TLS)
> Jan 22 20:09:57 Beau wpa_supplicant[940]: wlp6s0: CTRL-EVENT-EAP-FAILURE EAP authentication failed
> Jan 22 20:09:57 Beau wpa_supplicant[940]: wlp6s0: CTRL-EVENT-DISCONNECTED bssid=50:e4:e0:71:44:10 reason=23
> Jan 22 20:09:57 Beau wpa_supplicant[940]: wlp6s0: CTRL-EVENT-SSID-TEMP-DISABLED id=0 ssid="eduroam" auth_failures=1 duration=10 reason=AUTH_FAILED
> Jan 22 20:09:57 Beau wpa_supplicant[940]: wlp6s0: Added BSSID 50:e4:e0:71:44:10 into ignore list, ignoring for 10 seconds
> Jan 22 20:09:57 Beau wpa_supplicant[940]: wlp6s0: BSSID 50:e4:e0:71:44:10 ignore list count incremented to 2, ignoring for 10 seconds
> Jan 22 20:09:57 Beau wpa_supplicant[940]: wlp6s0: CTRL-EVENT-SSID-TEMP-DISABLED id=0 ssid="eduroam" auth_failures=2 duration=34 reason=CONN_FAILED
> Jan 22 20:10:20 Beau wpa_supplicant[940]: wlp6s0: Removed BSSID 50:e4:e0:71:44:10 from ignore list (clear)
> Jan 22 20:10:20 Beau wpa_supplicant[940]: wlp6s0: SME: Trying to authenticate with 50:e4:e0:71:44:10 (SSID='eduroam' freq=5180 MHz)
> Jan 22 20:10:20 Beau wpa_supplicant[940]: wlp6s0: Trying to associate with 50:e4:e0:71:44:10 (SSID='eduroam' freq=5180 MHz)
> Jan 22 20:10:20 Beau wpa_supplicant[940]: wlp6s0: Associated with 50:e4:e0:71:44:10
> Jan 22 20:10:20 Beau wpa_supplicant[940]: wlp6s0: CTRL-EVENT-SUBNET-STATUS-UPDATE status=0
> Jan 22 20:10:22 Beau wpa_supplicant[940]: wlp6s0: CTRL-EVENT-EAP-STARTED EAP authentication started
> Jan 22 20:10:22 Beau wpa_supplicant[940]: wlp6s0: CTRL-EVENT-EAP-PROPOSED-METHOD vendor=0 method=13
> Jan 22 20:10:22 Beau wpa_supplicant[940]: OpenSSL: tls_connection_ca_cert - Failed to load root certificates error:80000002:system library::No such file or directory
> Jan 22 20:10:22 Beau wpa_supplicant[940]: OpenSSL: pending error: error:10000080:BIO routines::no such file
> ```
Also do want to note that tried to replicate this in the fedora 43 workstation live iso and was able to connect to eduroam successfully
