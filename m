From: "capsudo" <capsudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Beeper - fix launcher badge
Date: Tue, 09 Jun 2026 20:03:38 +0000
Message-ID: <529945.c4663548650@nixpkgs.nixlore.dev>
In-Reply-To: <529945@nixpkgs.nixlore.dev>
References: <529945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529945#issuecomment-4663548650
X-GitHub-Login: capsudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I did not find a way to PM you on github so I'm dumping this here

This is an extract from my notes to show you I'm verbose by default, can't help it 😅. I actually thought it was a good thing to fully describe what the PR does, especially for this repo since one might not be familiar with the technical stuff used by a packages such as badges (I wasn't until few days ago)
```
v check dash to dock
	could be an issue with it, see https://github.com/micheleg/dash-to-dock/issues/1964
	setting in Dash to Dock > Launchers > Show icon Emblems > Application-provided counter overrides the notification counter 
	explained in https://github.com/3v1n0/dash-to-dock/blob/cc17cf3ebe32a2c2836d8f0affb1c6b7ac5643f5/schemas/org.gnome.shell.extensions.dash-to-dock.gschema.xml
	    <key name="application-counter-overrides-notifications" type="b">
	      <default>true</default>
	      <summary>Wether the application-provioded counter via Unity API should override the notifications or be summed to it</summary>
	      <description>If an application provides a counter through the Unity API, then such value will be used. Otherwise the counter will be summed with the unread notification numbers (if enabled)</description>
	    </key>
	Unity API is app.setBadgeCount(actualUnreadCount);
	=> setting is enabled so if Element or Proton Mail use it it should show correct badge number

	v check Element desktop (and Protonmail desktop) Unity API implementation

	Element calls it via IPC message "setBadgeCount"
	send by renderer in onUpdateStatusIndicator at https://github.com/element-hq/element-web/apps/web/src/components/structures/MatrixChat.tsx#L2122
	then setNotificationCount > this.electron.send("setBadgeCount", count, buffer); https://github.com/element-hq/element-web/apps/web/src/vector/platform/ElectronPlatform.tsx#L290
	recevied by Electron "server" in ipcMain.on("setBadgeCount", > app.badgeCount = count; at https://github.com/element-hq/element-web/apps/desktop/src/badge.ts 
	Note: for PWA this is handled differently, setNotificationCount modified at https://github.com/element-hq/element-web/apps/web/src/vector/platform/PWAPlatform.ts#L13 to call navigator.setAppBadge

	Proton Mail
	send in useInboxBadgeCount > invokeInboxDesktopIPC type = updateNotification at https://github.com/ProtonMail/WebClients/blob/0113e3d8d248562156fbdb0fb0cc624cb10fbcfb/applications/mail/src/app/hooks/useInboxBadgeCount.ts#L35
	then invokeInboxDesktopIPC > window.top.postMessage({ name: IPC_POST_MESSAGE_NAME, id: messageId, type, payload }, at https://github.com/ProtonMail/WebClients/blob/0113e3d8d248562156fbdb0fb0cc624cb10fbcfb/packages/shared/lib/desktop/ipcHelpers.ts#L28
	then in .on addHostUpdateListener via ipcRenderer.send("clientUpdate", { type, payload }) at https://github.com/ProtonMail/WebClients/blob/0113e3d8d248562156fbdb0fb0cc624cb10fbcfb/applications/inbox-desktop/src/preload.ts
	then ipcMain.on("clientUpdate" > case "updateNotification": handleIPCBadge(payload) in https://github.com/ProtonMail/WebClients/blob/0113e3d8d248562156fbdb0fb0cc624cb10fbcfb/applications/inbox-desktop/src/ipc/main.ts#L157
	then handleIPCBadge > setBadgeCount at https://github.com/ProtonMail/WebClients/blob/0113e3d8d248562156fbdb0fb0cc624cb10fbcfb/applications/inbox-desktop/src/ipc/notification.ts#L122
	received in setBadgeCount > app.setBadgeCount(value); at https://github.com/ProtonMail/WebClients/blob/0113e3d8d248562156fbdb0fb0cc624cb10fbcfb/applications/inbox-desktop/src/ipc/notification.ts#L55
	Note: for PWA this is handled differently, useInboxBadgeCount > navigator.setAppBadge at https://github.com/ProtonMail/WebClients/blob/0113e3d8d248562156fbdb0fb0cc624cb10fbcfb/applications/mail/src/app/hooks/useInboxBadgeCount.ts#L38
	
	
	CONCLUSION => ~~bug in dash-to-dock~~ change in Electron. see https://github.com/electron/electron/issues/51668
	Electron completely stripped out the Unity launcher service and all its associated APIs from the Electron core codebase. Because of this cleanup: app.badgeCount is now a total no-op on Linux in modern versions of Electron.
	Electron < 32: app.setBadgeCount → UnityLauncherAPI conditionally
	Electron >= 32/current: Linux SetBadgeCount may simply return false

		beeper v4.2.179 which uses Element ? (current use v42 cf https://github.com/element-hq/element-web/blob/cd8a1012c82be10178fb134ef8a791eef217b4c9/apps/desktop/package.json#L91)
		Proton mail v1.13.0 which uses Electron v40 cf https://github.com/ProtonMail/WebClients/blob/ab9aa70548532b199d947578520e81e4f50e1e94/applications/inbox-desktop/package.json#L77 
	=> need to wait for a fix ?
	=> actually also a bug in dash to dock, because manually sending gdbus emit works in dash to panel but not in dash to dock

		```
		badge() {
		  local desktop_id="$1"
		  local count="$2"

		  gdbus emit \
		    --session \
		    --object-path /com/canonical/unity/launcherentry \
		    --signal com.canonical.Unity.LauncherEntry.Update \
		    "application://${desktop_id}" \
		    "{'count': <int64 ${count}>, 'count-visible': <true>}"
		}

		badge-clear() {
		  local desktop_id="$1"

		  gdbus emit \
		    --session \
		    --object-path /com/canonical/unity/launcherentry \
		    --signal com.canonical.Unity.LauncherEntry.Update \
		    "application://${desktop_id}" \
		    "{'count': <int64 0>, 'count-visible': <false>}"
		}
		❯ badge beepertexts.desktop 5
		❯ badge proton-mail.desktop 5
		❯ badge org.gnome.Nautilus.desktop 5

		```
	issue opened => https://github.com/micheleg/dash-to-dock/issues/2611
	But also need to fix if on Electron side (https://github.com/electron/electron/issues/51668)
	option 1 => wait for it to be fixed and wait for new proton mail and beeper versions.
	option 2 => use web wrappers/pwa. but no web version for Beeper, only Element.
	=> CORRECTION. Dash to dock does listens to DBUS signals but it clears the badge when the signal sender closes the connection which is what gdbus emit does.
	=> CORRECTION 2: Unity badge support was not removed in Electron 33. Upstream only removed Unity support on May 20, 2026, currently targeting Electron 44.
	but libunity has been removed
	Beeper’s current version (4.2.179) is using Electron 38.3.0 and still contains it. 
```
