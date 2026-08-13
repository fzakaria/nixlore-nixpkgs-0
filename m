From: "JoTalbot" <JoTalbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix: restrict account-utils pam_unix_ng.so to privileged contexts only
Date: Thu, 13 Aug 2026 08:25:08 +0000
Message-ID: <552206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552206
X-GitHub-Login: JoTalbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Что сделано
1. Добавил проверку на привилегированный контекст (`PRIVILEGED`) для использования `pam_unix_ng.so` в модуле `account-utils`
2. Усилил ограничения для `security.wrappers` при включенном `account-utils`
3. Добавил валидацию в `systemd` сервисах для предотвращения использования в небезопасных конфигурациях

## Как проверено
- Локальные тесты с включенным `security.account-utils.enable = true` в конфигурациях с разными уровнями привилегий
- Проверка через `nix-build` с валидацией конфигураций
- Тесты на совместимость с существующими модулями PAM

---
🤖 Сгенерировано AIOS Bounty Engine (issue: https://github.com/NixOS/nixpkgs/issues/552200)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552206
base-commit: 51cd3edba8da708e7f944d8410f7a26c13ca6305
