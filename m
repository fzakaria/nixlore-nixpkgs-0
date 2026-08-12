From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: unable to login to server
Date: Wed, 12 Aug 2026 06:07:29 +0000
Message-ID: <551583.c5263012016@nixpkgs.nixlore.dev>
In-Reply-To: <551583@nixpkgs.nixlore.dev>
References: <551583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551583#issuecomment-5263012016
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried running `nextcloud --logdebug` and found in `~/.config/Nextcloud/logs` a lot of warnings:
```
2026-08-12 10:48:09:550 [ warning nextcloud.gui.application /build/source/src/gui/application.cpp:368 ]:        Config version migration was not possible.
2026-08-12 10:48:09:553 [ warning nextcloud.gui.application /build/source/src/gui/application.cpp:670 ]:        Migration result:  OCC::AccountManager::AccountsNotFound
2026-08-12 10:48:09:553 [ warning nextcloud.gui.application /build/source/src/gui/application.cpp:672 ]:        No accounts were migrated, prompting user to set up accounts and folders from scratch.
2026-08-12 10:48:09:579 [ warning qt.core.qobject.connect unknown:0 ]:  QObject::connect(QNetworkInformation, OCC::Application): invalid nullptr parameter
2026-08-12 10:48:09:623 [ warning default unknown:0 ]:  qmlRegisterType requires absolute URLs.
2026-08-12 10:48:09:624 [ warning default unknown:0 ]:  qmlRegisterType requires absolute URLs.
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:157 ]:    qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:157:13: Unable to assign [undefined] to double
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:158 ]:    qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:158:13: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:56 ]:     qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:56:9: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/AdvancedOptionsDialog.qml:26 ]:   qrc:/qml/src/gui/wizard/qml/AdvancedOptionsDialog.qml:26:9: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/ClientCertificateDialog.qml:27 ]: qrc:/qml/src/gui/wizard/qml/ClientCertificateDialog.qml:27:9: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/ClientCertificateDialog.qml:79 ]: qrc:/qml/src/gui/wizard/qml/ClientCertificateDialog.qml:79:13: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/ProxySettingsDialog.qml:69 ]:     qrc:/qml/src/gui/wizard/qml/ProxySettingsDialog.qml:69:9: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/ServerPage.qml:115 ]:     qrc:/qml/src/gui/wizard/qml/ServerPage.qml:115:25: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/ServerPage.qml:117 ]:     qrc:/qml/src/gui/wizard/qml/ServerPage.qml:117:25: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/ServerPage.qml:171 ]:     qrc:/qml/src/gui/wizard/qml/ServerPage.qml:171:29: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/ServerPage.qml:173 ]:     qrc:/qml/src/gui/wizard/qml/ServerPage.qml:173:29: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/ServerPage.qml:17 ]:      qrc:/qml/src/gui/wizard/qml/ServerPage.qml:17:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/ServerPage.qml:18 ]:      qrc:/qml/src/gui/wizard/qml/ServerPage.qml:18:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/ServerPage.qml:191 ]:     qrc:/qml/src/gui/wizard/qml/ServerPage.qml:191:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/ServerPage.qml:206 ]:     qrc:/qml/src/gui/wizard/qml/ServerPage.qml:206:13: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:18 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:18:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:19 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:19:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:20 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:20:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:21 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:21:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:22 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:22:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:23 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:23:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:24 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:24:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:26 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:26:5: Unable to assign [undefined] to double
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:21 ]: qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:21:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:22 ]: qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:22:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:24 ]: qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:24:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:30 ]: qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:30:9: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:32 ]: qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:32:9: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:170 ]:    qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:170:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:181 ]:    qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:181:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:339 ]:    qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:339:17: Unable to assign [undefined] to double
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:39 ]:     qrc:/qml/src/gui/wizard/qml/AccountWizardWindow.qml:39:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/AdvancedOptionsDialog.qml:16 ]:   qrc:/qml/src/gui/wizard/qml/AdvancedOptionsDialog.qml:16:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/ClientCertificateDialog.qml:16 ]: qrc:/qml/src/gui/wizard/qml/ClientCertificateDialog.qml:16:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/ClientCertificateDialog.qml:17 ]: qrc:/qml/src/gui/wizard/qml/ClientCertificateDialog.qml:17:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/ProxySettingsDialog.qml:23 ]:     qrc:/qml/src/gui/wizard/qml/ProxySettingsDialog.qml:23:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/ProxySettingsDialog.qml:24 ]:     qrc:/qml/src/gui/wizard/qml/ProxySettingsDialog.qml:24:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:18 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:18:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:19 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:19:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:20 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:20:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:21 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:21:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:22 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:22:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:23 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:23:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:24 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:24:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:26 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:26:5: Unable to assign [undefined] to double
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardDialogFrame.qml:17 ]:       qrc:/qml/src/gui/wizard/qml/WizardDialogFrame.qml:17:5: Unable to assign [undefined] to int
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardDialogFrame.qml:18 ]:       qrc:/qml/src/gui/wizard/qml/WizardDialogFrame.qml:18:5: Unable to assign [undefined] to int
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardDialogFrame.qml:47 ]:       qrc:/qml/src/gui/wizard/qml/WizardDialogFrame.qml:47:17: Unable to assign [undefined] to double
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:21 ]: qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:21:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:22 ]: qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:22:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:700 [ warning default qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:24 ]: qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:24:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:701 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:18 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:18:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:701 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:19 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:19:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:701 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:20 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:20:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:701 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:21 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:21:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:701 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:22 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:22:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:09:701 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:23 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:23:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:15:455 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:15:456 [ warning default qrc:/qml/src/gui/wizard/qml/ServerPage.qml:90 ]:      qrc:/qml/src/gui/wizard/qml/ServerPage.qml:90:25: Unable to assign [undefined] to QColor
2026-08-12 10:48:15:456 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:15:456 [ warning default qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:32 ]: qrc:/qml/src/gui/wizard/qml/WizardTextField.qml:32:9: Unable to assign [undefined] to QColor
2026-08-12 10:48:15:522 [ warning nextcloud.sync.networkjob.checkserver /build/source/src/libsync/networkjobs.cpp:673 ]:        No SSL session identifier / session ticket is used, this might impact sync performance negatively.
2026-08-12 10:48:15:593 [ warning nextcloud.sync.accessmanager /build/source/src/libsync/accessmanager.cpp:40 ]:        Server requested authentication and we didn't provide a user
2026-08-12 10:48:15:600 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:15:600 [ warning nextcloud.sync.networkjob.determineauthtype /build/source/src/libsync/networkjobs.cpp:1215 ]: Unknown WWW-Authenticate reply to auth-test PROPFIND: "basic realm=\"nextcloud\", charset=\"utf-8\""
2026-08-12 10:48:15:601 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:15:602 [ warning default qrc:/qml/src/gui/wizard/qml/BrowserAuthPage.qml:15 ]: qrc:/qml/src/gui/wizard/qml/BrowserAuthPage.qml:15:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:15:602 [ warning default qrc:/qml/src/gui/wizard/qml/BrowserAuthPage.qml:16 ]: qrc:/qml/src/gui/wizard/qml/BrowserAuthPage.qml:16:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:15:602 [ warning default qrc:/qml/src/gui/wizard/qml/BrowserAuthPage.qml:73 ]: qrc:/qml/src/gui/wizard/qml/BrowserAuthPage.qml:73:13: Unable to assign [undefined] to QColor
2026-08-12 10:48:15:602 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:15:603 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:15:699 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:18:622 [ warning nextcloud.sync.credentials.flow2auth /build/source/src/gui/creds/flow2auth.cpp:276 ]: Error string returned from the server: "Error transferring https://nextcloud.home.arpa/login/v2/poll - server replied: Not Found"
2026-08-12 10:48:18:622 [ warning nextcloud.sync.credentials.flow2auth /build/source/src/gui/creds/flow2auth.cpp:287 ]: Error when requesting: QUrl("https://nextcloud.home.arpa/login/v2/poll") - json returned: QJsonObject() - http status code: 404 - error: "no error occurred"
2026-08-12 10:48:18:622 [ warning nextcloud.sync.networkjob /build/source/src/libsync/abstractnetworkjob.cpp:219 ]:     QNetworkReply::ContentNotFoundError "We couldn’t find what you were looking for. It might have been moved or deleted. If you need help, contact your server administrator." QVariant(int, 404)
2026-08-12 10:48:18:622 [ warning nextcloud.sync.networkjob /build/source/src/libsync/abstractnetworkjob.cpp:488 ]:     Network request error "Error transferring https://nextcloud.home.arpa/login/v2/poll - server replied: Not Found" HTTP status 404 httpReason "Not Found"
2026-08-12 10:48:21:645 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:817 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:58:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/OptionRow.qml:19 ]:       qrc:/qml/src/gui/wizard/qml/OptionRow.qml:19:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/OptionRow.qml:20 ]:       qrc:/qml/src/gui/wizard/qml/OptionRow.qml:20:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/OptionRow.qml:30 ]:       qrc:/qml/src/gui/wizard/qml/OptionRow.qml:30:9: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/OptionRow.qml:31 ]:       qrc:/qml/src/gui/wizard/qml/OptionRow.qml:31:9: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/OptionRow.qml:45 ]:       qrc:/qml/src/gui/wizard/qml/OptionRow.qml:45:13: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/OptionRow.qml:53 ]:       qrc:/qml/src/gui/wizard/qml/OptionRow.qml:53:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:135 ]:        qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:135:21: Unable to assign [undefined] to double
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:138 ]:        qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:138:21: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:139 ]:        qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:139:21: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:156 ]:        qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:156:21: Unable to assign [undefined] to double
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:174 ]:        qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:174:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:20 ]: qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:20:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:21 ]: qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:21:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:39 ]: qrc:/qml/src/gui/wizard/qml/SyncOptionsPage.qml:39:17: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:18 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:18:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:19 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:19:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:20 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:20:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:21 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:21:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:22 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:22:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:23 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:23:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:24 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:24:5: Unable to assign [undefined] to QColor
2026-08-12 10:48:21:822 [ warning default qrc:/qml/src/gui/wizard/qml/WizardButton.qml:26 ]:    qrc:/qml/src/gui/wizard/qml/WizardButton.qml:26:5: Unable to assign [undefined] to double
2026-08-12 10:48:24:955 [ warning default qrc:/qml/src/gui/wizard/qml/OptionRow.qml:30 ]:       qrc:/qml/src/gui/wizard/qml/OptionRow.qml:30:9: Unable to assign [undefined] to QColor
2026-08-12 10:48:24:956 [ warning default qrc:/qml/src/gui/wizard/qml/OptionRow.qml:30 ]:       qrc:/qml/src/gui/wizard/qml/OptionRow.qml:30:9: Unable to assign [undefined] to QColor
2026-08-12 10:48:24:956 [ warning default qrc:/qml/src/gui/wizard/qml/OptionRow.qml:31 ]:       qrc:/qml/src/gui/wizard/qml/OptionRow.qml:31:9: Unable to assign [undefined] to QColor
2026-08-12 10:48:26:305 [ warning default qrc:/qml/src/gui/wizard/qml/OptionRow.qml:30 ]:       qrc:/qml/src/gui/wizard/qml/OptionRow.qml:30:9: Unable to assign [undefined] to QColor
2026-08-12 10:48:26:305 [ warning default qrc:/qml/src/gui/wizard/qml/OptionRow.qml:31 ]:       qrc:/qml/src/gui/wizard/qml/OptionRow.qml:31:9: Unable to assign [undefined] to QColor
```
For comparison, this is from the previous version:
```
2026-08-12 10:46:29:766 [ warning nextcloud.gui.application /build/source/src/gui/application.cpp:330 ]:        Config version migration was not possible.
2026-08-12 10:46:29:770 [ warning nextcloud.gui.application /build/source/src/gui/application.cpp:515 ]:        Migration result:  OCC::AccountManager::AccountsNotFound
2026-08-12 10:46:29:770 [ warning nextcloud.gui.application /build/source/src/gui/application.cpp:517 ]:        No accounts were migrated, prompting user to set up accounts and folders from scratch.
2026-08-12 10:46:29:778 [ warning qt.core.qobject.connect unknown:0 ]:  QObject::connect(QNetworkInformation, OCC::Application): invalid nullptr parameter
2026-08-12 10:46:29:803 [ warning default unknown:0 ]:  qmlRegisterType requires absolute URLs.
2026-08-12 10:46:29:804 [ warning default unknown:0 ]:  qmlRegisterType requires absolute URLs.
2026-08-12 10:46:29:925 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:887 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:887:13: QML Connections: Detected function "onInteractiveActivityReceived" in Connections element. This is probably intended to be a signal handler but no signal of the target matches the name.
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:360 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:360: TypeError: Cannot read property 'unifiedSearchResultsListModel' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:361 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:361: TypeError: Cannot read property 'isConnected' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:362 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:362: TypeError: Cannot read property 'unifiedSearchResultsListModel' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:504 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:504: TypeError: Cannot read property 'isConnected' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:569 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:569: TypeError: Cannot read property 'isAssistantEnabled' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:604 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:604: TypeError: Cannot read property 'assistantMessages' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:657 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:657: TypeError: Cannot read property 'assistantResponse' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:669 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:669: TypeError: Cannot read property 'assistantError' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:670 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:670: TypeError: Cannot read property 'assistantError' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:692 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:692: TypeError: Cannot read property 'unifiedSearchResultsListModel' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:693 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:693: TypeError: Cannot read property 'unifiedSearchResultsListModel' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:720 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:720: TypeError: Cannot read property 'unifiedSearchResultsListModel' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:722 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:722: TypeError: Cannot read property 'unifiedSearchResultsListModel' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:723 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:723: TypeError: Cannot read property 'unifiedSearchResultsListModel' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:741 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:741: TypeError: Cannot read property 'unifiedSearchResultsListModel' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/MainWindow.qml:779 ]:   qrc:/qml/src/gui/tray/MainWindow.qml:779: TypeError: Cannot read property 'unifiedSearchResultsListModel' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/SyncStatus.qml:106 ]:   qrc:/qml/src/gui/tray/SyncStatus.qml:106: TypeError: Cannot read property 'hasLocalFolder' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/SyncStatus.qml:121 ]:   qrc:/qml/src/gui/tray/SyncStatus.qml:121:9: Unable to assign [undefined] to bool
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/SyncStatus.qml:134 ]:   qrc:/qml/src/gui/tray/SyncStatus.qml:134: TypeError: Cannot read property 'needsToSignTermsOfService' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/TrayFoldersMenuButton.qml:15 ]: qrc:/qml/src/gui/tray/TrayFoldersMenuButton.qml:15: TypeError: Cannot read property 'implicitWidth' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/TrayFoldersMenuButton.qml:20 ]: qrc:/qml/src/gui/tray/TrayFoldersMenuButton.qml:20: TypeError: Cannot read property 'groupFolders' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/TrayWindowHeader.qml:59 ]:      qrc:/qml/src/gui/tray/TrayWindowHeader.qml:59: TypeError: Cannot read property 'hasLocalFolder' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/TrayWindowHeader.qml:79 ]:      qrc:/qml/src/gui/tray/TrayWindowHeader.qml:79: TypeError: Cannot read property 'isAssistantEnabled' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/TrayWindowHeader.qml:80 ]:      qrc:/qml/src/gui/tray/TrayWindowHeader.qml:80: TypeError: Cannot read property 'featuredAppIcon' of null
2026-08-12 10:46:29:977 [ warning default qrc:/qml/src/gui/tray/TrayWindowHeader.qml:84 ]:      qrc:/qml/src/gui/tray/TrayWindowHeader.qml:84: TypeError: Cannot read property 'featuredAppAccessibleName' of null
2026-08-12 10:46:40:257 [ warning nextcloud.sync.networkjob.checkserver /build/source/src/libsync/networkjobs.cpp:678 ]:        No SSL session identifier / session ticket is used, this might impact sync performance negatively.
2026-08-12 10:46:40:324 [ warning nextcloud.sync.accessmanager /build/source/src/libsync/accessmanager.cpp:40 ]:        Server requested authentication and we didn't provide a user
2026-08-12 10:46:40:324 [ warning nextcloud.sync.networkjob.determineauthtype /build/source/src/libsync/networkjobs.cpp:1226 ]: Unknown WWW-Authenticate reply to auth-test PROPFIND: "basic realm=\"nextcloud\", charset=\"utf-8\""
```
---

The browser part worked this time. It seems inconsistent since there isn't a way to copy the link manually now. Although, once I try to select what to sync, it has issues again since the UI is still somewhat messed up. Can't get past it.

https://github.com/user-attachments/assets/c476d1f4-f4ff-40fe-b49d-da236606779a

The only other logs I see running in the terminal is:
```
kf.service.services: The desktop entry file "/home/justin/.local/share/applications/trash:⁄.desktop" has Type= "Link" instead of "Application" or "Service"
kf.service.sycoca: Invalid Service :  "/home/justin/.local/share/applications/trash:⁄.desktop"
```
Not anything remotely relevant. I don't think the browser issue yielded any logs either from before.
