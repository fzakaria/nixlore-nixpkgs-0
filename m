From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: add D-Bus policy to access wpa_supplicant
Date: Mon, 06 Apr 2026 14:13:56 +0000
Message-ID: <482749.c4192710920@nixpkgs.nixlore.dev>
In-Reply-To: <482749@nixpkgs.nixlore.dev>
References: <482749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482749#issuecomment-4192710920
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli perhaps the behaviour you are seeing is due to this? https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/116?u=lyndeno
>
> Maybe the changes made to wpa_supplicant solve some things addresses by this PR?

The `geoclue` policy we ship does give the geoclue user access to the wpa_supplicant dbus endpoints:
```xml
  <policy user="geoclue">
    <!-- Only allow geoclue to own the name on the bus -->
    <allow own="org.freedesktop.GeoClue2"/>

    <!-- Also give geoclue access to wpa_supplicant API -->
    <allow receive_sender="fi.w1.wpa_supplicant1"
           receive_type="signal"/>

    <allow send_destination="fi.w1.wpa_supplicant1"
           send_interface="org.freedesktop.DBus.Properties"
           send_member="Get"/>

    <allow send_destination="fi.w1.wpa_supplicant1"
           send_interface="org.freedesktop.DBus.Properties"
           send_member="GetAll"/>

    <allow send_destination="fi.w1.wpa_supplicant1"
           send_interface="org.freedesktop.DBus.Introspectable"/>

    <allow send_destination="fi.w1.wpa_supplicant1"
           send_interface="fi.w1.wpa_supplicant1.Interface"
           send_type="method_call"
           send_member="Scan"/>
  </policy>
```
 Which user `wpa_supplicant` runs as shouldn't matter.

I think next steps would probably best for @domenkozar to check if he's still able to reproduce the issue on a vanilla nixos system (without this PR), and if so, compare his setup with mine, to see what's causing the regression.
