From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] simplelogin: init at 4.82.4
Date: Sat, 02 May 2026 16:41:41 +0000
Message-ID: <515907.patch.392b6c7e7796@nixpkgs.nixlore.dev>
In-Reply-To: <515907@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907/commits/392b6c7e7796ed961b53a90401b846216d54e7cb
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 .../si/simplelogin/arrowtype-timestamp.patch  | 137 ++++++
 .../email-handler-listen-address.patch        |  19 +
 .../si/simplelogin/flask-admin-theme.patch    |   5 +
 .../flask-blueprint-endpoints.patch           | 377 ++++++++++++++++
 .../si/simplelogin/oauth-blueprint-name.patch |   5 +
 pkgs/by-name/si/simplelogin/package.nix       | 235 ++++++++++
 .../by-name/si/simplelogin/re2-fallback.patch |  57 +++
 .../simplelogin/sqlalchemy-2-migration.patch  |  11 +
 .../sqlalchemy-2-runtime-exec.patch           | 402 ++++++++++++++++++
 .../sqlalchemy-2-unmapped-annotation.patch    |  13 +
 pkgs/by-name/si/simplelogin/upload-dir.patch  |  12 +
 .../si/simplelogin/wtforms-email-field.patch  |  11 +
 12 files changed, 1284 insertions(+)
 create mode 100644 pkgs/by-name/si/simplelogin/arrowtype-timestamp.patch
 create mode 100644 pkgs/by-name/si/simplelogin/email-handler-listen-address.patch
 create mode 100644 pkgs/by-name/si/simplelogin/flask-admin-theme.patch
 create mode 100644 pkgs/by-name/si/simplelogin/flask-blueprint-endpoints.patch
 create mode 100644 pkgs/by-name/si/simplelogin/oauth-blueprint-name.patch
 create mode 100644 pkgs/by-name/si/simplelogin/package.nix
 create mode 100644 pkgs/by-name/si/simplelogin/re2-fallback.patch
 create mode 100644 pkgs/by-name/si/simplelogin/sqlalchemy-2-migration.patch
 create mode 100644 pkgs/by-name/si/simplelogin/sqlalchemy-2-runtime-exec.patch
 create mode 100644 pkgs/by-name/si/simplelogin/sqlalchemy-2-unmapped-annotation.patch
 create mode 100644 pkgs/by-name/si/simplelogin/upload-dir.patch
 create mode 100644 pkgs/by-name/si/simplelogin/wtforms-email-field.patch

diff --git a/pkgs/by-name/si/simplelogin/arrowtype-timestamp.patch b/pkgs/by-name/si/simplelogin/arrowtype-timestamp.patch
new file mode 100644
index 000000000000..eca3c4ce5e4c
--- /dev/null
+++ b/pkgs/by-name/si/simplelogin/arrowtype-timestamp.patch
@@ -0,0 +1,137 @@
+diff --git a/app/account_linking.py b/app/account_linking.py
+index 13359da..72d437c 100644
+--- a/app/account_linking.py
++++ b/app/account_linking.py
+@@ -73 +73 @@ def send_user_plan_changed_event(
+-        event = UserPlanChanged(plan_end_time=subscription_end.timestamp)
++        event = UserPlanChanged(plan_end_time=subscription_end.timestamp())
+diff --git a/app/admin/manual_subscription.py b/app/admin/manual_subscription.py
+index 222ce2a..99db430 100644
+--- a/app/admin/manual_subscription.py
++++ b/app/admin/manual_subscription.py
+@@ -58 +58 @@ class ManualSubscriptionAdmin(SLModelView):
+-                    user_plan_change=UserPlanChanged(plan_end_time=sub.end_at.timestamp)
++                    user_plan_change=UserPlanChanged(plan_end_time=sub.end_at.timestamp())
+diff --git a/app/admin/user.py b/app/admin/user.py
+index e5d65bd..53b8ea8 100644
+--- a/app/admin/user.py
++++ b/app/admin/user.py
+@@ -69 +69 @@ def manual_upgrade(way: str, ids: list[int], is_giveaway: bool):
+-                        plan_end_time=manual_sub.end_at.timestamp
++                        plan_end_time=manual_sub.end_at.timestamp()
+@@ -90 +90 @@ def manual_upgrade(way: str, ids: list[int], is_giveaway: bool):
+-                        plan_end_time=manual_sub.end_at.timestamp
++                        plan_end_time=manual_sub.end_at.timestamp()
+diff --git a/app/alias_delete.py b/app/alias_delete.py
+index ac7b587..0484ad0 100644
+--- a/app/alias_delete.py
++++ b/app/alias_delete.py
+@@ -163 +163 @@ def __perform_alias_restore(user: User, alias: Alias) -> None:
+-                created_at=int(alias.created_at.timestamp),
++                created_at=int(alias.created_at.timestamp()),
+diff --git a/app/alias_utils.py b/app/alias_utils.py
+index 13c58ea..6b13fbb 100644
+--- a/app/alias_utils.py
++++ b/app/alias_utils.py
+@@ -562 +562 @@ def transfer_alias(alias: Alias, new_user: User, new_mailboxes: [Mailbox]):
+-                created_at=int(alias.created_at.timestamp),
++                created_at=int(alias.created_at.timestamp()),
+@@ -580 +580 @@ def change_alias_status(
+-        created_at=int(alias.created_at.timestamp),
++        created_at=int(alias.created_at.timestamp()),
+diff --git a/app/api/serializer.py b/app/api/serializer.py
+index c9ffe21..f16cce7 100644
+--- a/app/api/serializer.py
++++ b/app/api/serializer.py
+@@ -45 +45 @@ def serialize_alias_info(alias_info: AliasInfo) -> dict:
+-        "creation_timestamp": alias_info.alias.created_at.timestamp,
++        "creation_timestamp": alias_info.alias.created_at.timestamp(),
+@@ -61 +61 @@ def serialize_alias_info_v2(alias_info: AliasInfo) -> dict:
+-        "creation_timestamp": alias_info.alias.created_at.timestamp,
++        "creation_timestamp": alias_info.alias.created_at.timestamp(),
+@@ -85 +85 @@ def serialize_alias_info_v2(alias_info: AliasInfo) -> dict:
+-            "timestamp": email_log.created_at.timestamp,
++            "timestamp": email_log.created_at.timestamp(),
+@@ -100 +100 @@ def serialize_contact(contact: Contact, existed=False) -> dict:
+-        "creation_timestamp": contact.created_at.timestamp,
++        "creation_timestamp": contact.created_at.timestamp(),
+@@ -113 +113 @@ def serialize_contact(contact: Contact, existed=False) -> dict:
+-        res["last_email_sent_timestamp"] = email_log.created_at.timestamp
++        res["last_email_sent_timestamp"] = email_log.created_at.timestamp()
+diff --git a/app/api/views/alias.py b/app/api/views/alias.py
+index ce825b7..d8c06d9 100644
+--- a/app/api/views/alias.py
++++ b/app/api/views/alias.py
+@@ -239 +239 @@ def get_alias_activities(alias_id):
+-            "timestamp": alias_log.when.timestamp,
++            "timestamp": alias_log.when.timestamp(),
+diff --git a/app/api/views/custom_domain.py b/app/api/views/custom_domain.py
+index 56046d1..ea06492 100644
+--- a/app/api/views/custom_domain.py
++++ b/app/api/views/custom_domain.py
+@@ -19 +19 @@ def custom_domain_to_dict(custom_domain: CustomDomain):
+-        "creation_timestamp": custom_domain.created_at.timestamp,
++        "creation_timestamp": custom_domain.created_at.timestamp(),
+@@ -56 +56 @@ def get_custom_domain_trash(custom_domain_id: int):
+-                "deletion_timestamp": dda.created_at.timestamp,
++                "deletion_timestamp": dda.created_at.timestamp(),
+diff --git a/app/api/views/mailbox.py b/app/api/views/mailbox.py
+index ad9c5ec..0d724cb 100644
+--- a/app/api/views/mailbox.py
++++ b/app/api/views/mailbox.py
+@@ -21 +21 @@ def mailbox_to_dict(mailbox: Mailbox):
+-        "creation_timestamp": mailbox.created_at.timestamp,
++        "creation_timestamp": mailbox.created_at.timestamp(),
+diff --git a/app/api/views/user_info.py b/app/api/views/user_info.py
+index 2f72759..773a1ae 100644
+--- a/app/api/views/user_info.py
++++ b/app/api/views/user_info.py
+@@ -35 +35 @@ def user_to_dict(user: User) -> dict:
+-        "trial_end_timestamp": user.trial_end.timestamp if user.trial_end else None,
++        "trial_end_timestamp": user.trial_end.timestamp() if user.trial_end else None,
+diff --git a/app/coupon_utils.py b/app/coupon_utils.py
+index c1bf71b..6f2cdff 100644
+--- a/app/coupon_utils.py
++++ b/app/coupon_utils.py
+@@ -94 +94 @@ def redeem_coupon(coupon_code: str, user: User) -> Optional[Coupon]:
+-            user_plan_change=UserPlanChanged(plan_end_time=sub.end_at.timestamp)
++            user_plan_change=UserPlanChanged(plan_end_time=sub.end_at.timestamp())
+diff --git a/app/jobs/event_jobs.py b/app/jobs/event_jobs.py
+index 0d48aa1..7e1f61d 100644
+--- a/app/jobs/event_jobs.py
++++ b/app/jobs/event_jobs.py
+@@ -30 +30 @@ def send_alias_creation_events_for_user(
+-                created_at=int(alias.created_at.timestamp),
++                created_at=int(alias.created_at.timestamp()),
+diff --git a/app/jobs/sync_subscription_job.py b/app/jobs/sync_subscription_job.py
+index c42f467..9d5561f 100644
+--- a/app/jobs/sync_subscription_job.py
++++ b/app/jobs/sync_subscription_job.py
+@@ -46 +46 @@ class SyncSubscriptionJob:
+-                content = UserPlanChanged(plan_end_time=plan_end.timestamp)
++                content = UserPlanChanged(plan_end_time=plan_end.timestamp())
+diff --git a/app/jose_utils.py b/app/jose_utils.py
+index 7771d53..29dd851 100644
+--- a/app/jose_utils.py
++++ b/app/jose_utils.py
+@@ -38,3 +38,3 @@ def make_id_token(
+-        "exp": arrow.now().shift(hours=1).timestamp,
+-        "iat": arrow.now().timestamp,
+-        "auth_time": arrow.now().timestamp,
++        "exp": arrow.now().shift(hours=1).timestamp(),
++        "iat": arrow.now().timestamp(),
++        "auth_time": arrow.now().timestamp(),
+diff --git a/app/models.py b/app/models.py
+index 4f6aebc..dfc9b6d 100644
+--- a/app/models.py
++++ b/app/models.py
+@@ -1872 +1872 @@ class Alias(Base, ModelMixin):
+-            created_at=int(new_alias.created_at.timestamp),
++            created_at=int(new_alias.created_at.timestamp()),
+diff --git a/app/subscription_webhook.py b/app/subscription_webhook.py
+index 8239548..6a9871e 100644
+--- a/app/subscription_webhook.py
++++ b/app/subscription_webhook.py
+@@ -13 +13 @@ def execute_subscription_webhook(user: User):
+-        sl_subscription_end = subscription_end.timestamp
++        sl_subscription_end = subscription_end.timestamp()
diff --git a/pkgs/by-name/si/simplelogin/email-handler-listen-address.patch b/pkgs/by-name/si/simplelogin/email-handler-listen-address.patch
new file mode 100644
index 000000000000..95ec88d0125f
--- /dev/null
+++ b/pkgs/by-name/si/simplelogin/email-handler-listen-address.patch
@@ -0,0 +1,19 @@
+diff --git a/email_handler.py b/email_handler.py
+index 89b11c2..ff75b95 100644
+--- a/email_handler.py
++++ b/email_handler.py
+@@ -2489 +2489 @@ class MailHandler:
+-def main(port: int):
++def main(port: int, host: str = "0.0.0.0"):
+@@ -2493 +2493 @@ def main(port: int):
+-        hostname="0.0.0.0",
++        hostname=host,
+@@ -2511,0 +2512,3 @@ if __name__ == "__main__":
++    parser.add_argument(
++        "-H", "--host", help="SMTP address to listen on", default="0.0.0.0"
++    )
+@@ -2517,2 +2520,2 @@ if __name__ == "__main__":
+-    LOG.i("Listen for port %s", args.port)
+-    main(port=args.port)
++    LOG.i("Listen for %s:%s", args.host, args.port)
++    main(host=args.host, port=args.port)
diff --git a/pkgs/by-name/si/simplelogin/flask-admin-theme.patch b/pkgs/by-name/si/simplelogin/flask-admin-theme.patch
new file mode 100644
index 000000000000..6c752dcc87be
--- /dev/null
+++ b/pkgs/by-name/si/simplelogin/flask-admin-theme.patch
@@ -0,0 +1,5 @@
+--- a/app/admin/index.py
++++ b/app/admin/index.py
+@@ -41 +41 @@
+-    admin = Admin(name="SimpleLogin", template_mode="bootstrap4")
++    admin = Admin(name="SimpleLogin")
diff --git a/pkgs/by-name/si/simplelogin/flask-blueprint-endpoints.patch b/pkgs/by-name/si/simplelogin/flask-blueprint-endpoints.patch
new file mode 100644
index 000000000000..1d9b7ef84c3c
--- /dev/null
+++ b/pkgs/by-name/si/simplelogin/flask-blueprint-endpoints.patch
@@ -0,0 +1,377 @@
+--- a/app/admin/base.py
++++ b/app/admin/base.py
+@@ -214 +214 @@
+-        return redirect_destination or redirect(url_for("admin.email_search.index"))
++        return redirect_destination or redirect(url_for("email_search.index"))
+--- a/app/admin/custom_domain_search.py
++++ b/app/admin/custom_domain_search.py
+@@ -269 +269 @@
+-            return redirect(url_for("admin.custom_domain_search.index"))
++            return redirect(url_for("custom_domain_search.index"))
+@@ -275 +275 @@
+-            return redirect(url_for("admin.custom_domain_search.index"))
++            return redirect(url_for("custom_domain_search.index"))
+@@ -280 +280 @@
+-            return redirect(url_for("admin.custom_domain_search.index"))
++            return redirect(url_for("custom_domain_search.index"))
+@@ -291 +291 @@
+-                url_for("admin.custom_domain_search.index", query=domain_name)
++                url_for("custom_domain_search.index", query=domain_name)
+@@ -315 +315 @@
+-        return redirect(url_for("admin.custom_domain_search.index", query=domain_name))
++        return redirect(url_for("custom_domain_search.index", query=domain_name))
+--- a/app/admin/email_search.py
++++ b/app/admin/email_search.py
+@@ -750 +750 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -755 +755 @@
+-            return redirect(url_for("admin.email_search.index", query=user_id))
++            return redirect(url_for("email_search.index", query=user_id))
+@@ -759 +759 @@
+-            return redirect(url_for("admin.email_search.index", query=user_id))
++            return redirect(url_for("email_search.index", query=user_id))
+@@ -765 +765 @@
+-            return redirect(url_for("admin.email_search.index", query=user.email))
++            return redirect(url_for("email_search.index", query=user.email))
+@@ -773 +773 @@
+-            return redirect(url_for("admin.email_search.index", query=user.email))
++            return redirect(url_for("email_search.index", query=user.email))
+@@ -795 +795 @@
+-        return redirect(url_for("admin.email_search.index", query=user.email))
++        return redirect(url_for("email_search.index", query=user.email))
+@@ -802 +802 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -807 +807 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -811 +811 @@
+-            return redirect(url_for("admin.email_search.index", query=user_id))
++            return redirect(url_for("email_search.index", query=user_id))
+@@ -815 +815 @@
+-            return redirect(url_for("admin.email_search.index", query=user.email))
++            return redirect(url_for("email_search.index", query=user.email))
+@@ -825 +825 @@
+-        return redirect(url_for("admin.email_search.index", query=user.email))
++        return redirect(url_for("email_search.index", query=user.email))
+@@ -834 +834 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -837 +837 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -844 +844 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -848 +848 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -853 +853 @@
+-            return redirect(url_for("admin.email_search.index", query=user_id))
++            return redirect(url_for("email_search.index", query=user_id))
+@@ -869 +869 @@
+-        return redirect(url_for("admin.email_search.index", query=user.email))
++        return redirect(url_for("email_search.index", query=user.email))
+@@ -878 +878 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -881 +881 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -888 +888 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -892 +892 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -897 +897 @@
+-            return redirect(url_for("admin.email_search.index", query=user_id))
++            return redirect(url_for("email_search.index", query=user_id))
+@@ -913 +913 @@
+-        return redirect(url_for("admin.email_search.index", query=user.email))
++        return redirect(url_for("email_search.index", query=user.email))
+@@ -924 +924 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -927 +927 @@
+-            return redirect(url_for("admin.email_search.index", query=user_id))
++            return redirect(url_for("email_search.index", query=user_id))
+@@ -933 +933 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -938 +938 @@
+-            return redirect(url_for("admin.email_search.index", query=user_id))
++            return redirect(url_for("email_search.index", query=user_id))
+@@ -942 +942 @@
+-            return redirect(url_for("admin.email_search.index", query=user.email))
++            return redirect(url_for("email_search.index", query=user.email))
+@@ -950 +950 @@
+-        return redirect(url_for("admin.email_search.index", query=user.email))
++        return redirect(url_for("email_search.index", query=user.email))
+@@ -961 +961 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -964 +964 @@
+-            return redirect(url_for("admin.email_search.index", query=user_id))
++            return redirect(url_for("email_search.index", query=user_id))
+@@ -970 +970 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -975 +975 @@
+-            return redirect(url_for("admin.email_search.index", query=user_id))
++            return redirect(url_for("email_search.index", query=user_id))
+@@ -979 +979 @@
+-            return redirect(url_for("admin.email_search.index", query=user.email))
++            return redirect(url_for("email_search.index", query=user.email))
+@@ -987 +987 @@
+-        return redirect(url_for("admin.email_search.index", query=user.email))
++        return redirect(url_for("email_search.index", query=user.email))
+@@ -995 +995 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1001 +1001 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1006 +1006 @@
+-            return redirect(url_for("admin.email_search.index", query=user_id))
++            return redirect(url_for("email_search.index", query=user_id))
+@@ -1013 +1013 @@
+-            return redirect(url_for("admin.email_search.index", query=user.email))
++            return redirect(url_for("email_search.index", query=user.email))
+@@ -1048 +1048 @@
+-        return redirect(url_for("admin.email_search.index", query=user.email))
++        return redirect(url_for("email_search.index", query=user.email))
+@@ -1057 +1057 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1063 +1063 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1068 +1068 @@
+-            return redirect(url_for("admin.email_search.index", query=user_id))
++            return redirect(url_for("email_search.index", query=user_id))
+@@ -1076 +1076 @@
+-            return redirect(url_for("admin.email_search.index", query=user.email))
++            return redirect(url_for("email_search.index", query=user.email))
+@@ -1081 +1081 @@
+-            return redirect(url_for("admin.email_search.index", query=user.email))
++            return redirect(url_for("email_search.index", query=user.email))
+@@ -1102 +1102 @@
+-        return redirect(url_for("admin.email_search.index"))
++        return redirect(url_for("email_search.index"))
+@@ -1111 +1111 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1117 +1117 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1122 +1122 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1128 +1128 @@
+-                    "admin.email_search.index", query=alias.email, search_type="alias"
++                    "email_search.index", query=alias.email, search_type="alias"
+@@ -1165 +1165 @@
+-            url_for("admin.email_search.index", query=alias.email, search_type="alias")
++            url_for("email_search.index", query=alias.email, search_type="alias")
+@@ -1176 +1176 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1182 +1182 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1187 +1187 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1193 +1193 @@
+-                    "admin.email_search.index", query=alias.email, search_type="alias"
++                    "email_search.index", query=alias.email, search_type="alias"
+@@ -1204 +1204 @@
+-                    "admin.email_search.index", query=alias_email, search_type="alias"
++                    "email_search.index", query=alias_email, search_type="alias"
+@@ -1233 +1233 @@
+-                    "admin.email_search.index", query=user_email, search_type="email"
++                    "email_search.index", query=user_email, search_type="email"
+@@ -1236 +1236 @@
+-        return redirect(url_for("admin.email_search.index"))
++        return redirect(url_for("email_search.index"))
+@@ -1246 +1246 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1252 +1252 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1257 +1257 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1264 +1264 @@
+-                    "admin.email_search.index", query=mailbox.email, search_type="email"
++                    "email_search.index", query=mailbox.email, search_type="email"
+@@ -1277 +1277 @@
+-                "admin.email_search.index", query=mailbox.email, search_type="email"
++                "email_search.index", query=mailbox.email, search_type="email"
+@@ -1289 +1289 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1295 +1295 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1300 +1300 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1318 +1318 @@
+-                "admin.email_search.index", query=mailbox.email, search_type="email"
++                "email_search.index", query=mailbox.email, search_type="email"
+@@ -1330 +1330 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1336 +1336 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1341 +1341 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1359 +1359 @@
+-                "admin.email_search.index", query=mailbox.email, search_type="email"
++                "email_search.index", query=mailbox.email, search_type="email"
+@@ -1369 +1369 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1375 +1375 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1380 +1380 @@
+-            return redirect(url_for("admin.email_search.index"))
++            return redirect(url_for("email_search.index"))
+@@ -1386 +1386 @@
+-                    "admin.email_search.index", query=mailbox.email, search_type="email"
++                    "email_search.index", query=mailbox.email, search_type="email"
+@@ -1396 +1396 @@
+-                    "admin.email_search.index", query=mailbox.email, search_type="email"
++                    "email_search.index", query=mailbox.email, search_type="email"
+@@ -1429,3 +1429,3 @@
+-                "admin.email_search.index", query=mailbox.email, search_type="email"
+-            )
+-        )
++                "email_search.index", query=mailbox.email, search_type="email"
++            )
++        )
+--- a/app/admin/index.py
++++ b/app/admin/index.py
+@@ -44 +44 @@
+-    admin.add_view(EmailSearchAdmin(name="Email Search", endpoint="admin.email_search"))
++    admin.add_view(EmailSearchAdmin(name="Email Search", endpoint="email_search"))
+@@ -47 +47 @@
+-            name="Custom domain search", endpoint="admin.custom_domain_search"
++            name="Custom domain search", endpoint="custom_domain_search"
+@@ -51 +51 @@
+-        AbuserLookupAdmin(name="Abuser Lookup", endpoint="admin.abuser_lookup")
++        AbuserLookupAdmin(name="Abuser Lookup", endpoint="abuser_lookup")
+@@ -53 +53 @@
+-    admin.add_view(DomainCheckAdmin(name="Domain Check", endpoint="admin.domain_check"))
++    admin.add_view(DomainCheckAdmin(name="Domain Check", endpoint="domain_check"))
+--- a/templates/admin/abuser_lookup.html
++++ b/templates/admin/abuser_lookup.html
+@@ -26 +26 @@
+-            <a href="/admin/admin.email_search/?query={{ bundle.get("user").email }}">{{ bundle.get("user").email }}</a>
++            <a href="/admin/email_search/?query={{ bundle.get("user").email }}">{{ bundle.get("user").email }}</a>
+--- a/templates/admin/custom_domain_search.html
++++ b/templates/admin/custom_domain_search.html
+@@ -448 +448 @@
+-            <a href="{{ url_for('admin.email_search.index', query=user.email, search_type='email') }}">
++            <a href="{{ url_for('email_search.index', query=user.email, search_type='email') }}">
+@@ -821 +821 @@
+-                            <a href="{{ url_for('admin.email_search.index', query=alias.email, search_type='alias') }}">{{ alias.email }}</a>
++                            <a href="{{ url_for('email_search.index', query=alias.email, search_type='alias') }}">{{ alias.email }}</a>
+@@ -837 +837 @@
+-                        <a class="page-link" href="{{ url_for('admin.custom_domain_search.index', query=query, **{'alias_page_' ~ domain.id: alias_page - 1}) }}">
++                        <a class="page-link" href="{{ url_for('custom_domain_search.index', query=query, **{'alias_page_' ~ domain.id: alias_page - 1}) }}">
+@@ -851 +851 @@
+-                        <a class="page-link" href="{{ url_for('admin.custom_domain_search.index', query=query, **{'alias_page_' ~ domain.id: page_num}) }}">
++                        <a class="page-link" href="{{ url_for('custom_domain_search.index', query=query, **{'alias_page_' ~ domain.id: page_num}) }}">
+@@ -859 +859 @@
+-                        <a class="page-link" href="{{ url_for('admin.custom_domain_search.index', query=query, **{'alias_page_' ~ domain.id: alias_page + 1}) }}">
++                        <a class="page-link" href="{{ url_for('custom_domain_search.index', query=query, **{'alias_page_' ~ domain.id: alias_page + 1}) }}">
+@@ -927 +927 @@
+-                        <a class="page-link" href="{{ url_for('admin.custom_domain_search.index', query=query, **{'deleted_alias_page_' ~ domain.id: deleted_alias_page - 1}) }}">
++                        <a class="page-link" href="{{ url_for('custom_domain_search.index', query=query, **{'deleted_alias_page_' ~ domain.id: deleted_alias_page - 1}) }}">
+@@ -941 +941 @@
+-                        <a class="page-link" href="{{ url_for('admin.custom_domain_search.index', query=query, **{'deleted_alias_page_' ~ domain.id: page_num}) }}">
++                        <a class="page-link" href="{{ url_for('custom_domain_search.index', query=query, **{'deleted_alias_page_' ~ domain.id: page_num}) }}">
+@@ -949 +949 @@
+-                        <a class="page-link" href="{{ url_for('admin.custom_domain_search.index', query=query, **{'deleted_alias_page_' ~ domain.id: deleted_alias_page + 1}) }}">
++                        <a class="page-link" href="{{ url_for('custom_domain_search.index', query=query, **{'deleted_alias_page_' ~ domain.id: deleted_alias_page + 1}) }}">
+@@ -995 +995 @@
+-          <form action="{{ url_for('admin.custom_domain_search.delete_custom_domain') }}"
++          <form action="{{ url_for('custom_domain_search.delete_custom_domain') }}"
+--- a/templates/admin/email_search.html
++++ b/templates/admin/email_search.html
+@@ -299 +299 @@
+-              <form action="{{ url_for('admin.email_search.disable_2fa') }}"
++              <form action="{{ url_for('email_search.disable_2fa') }}"
+@@ -320 +320 @@
+-              <form action="{{ url_for('admin.email_search.stop_user_deletion') }}"
++              <form action="{{ url_for('email_search.stop_user_deletion') }}"
+@@ -415 +415 @@
+-        <form action="{{ url_for('admin.email_search.mark_abuser') }}"
++        <form action="{{ url_for('email_search.mark_abuser') }}"
+@@ -463 +463 @@
+-        <form action="{{ url_for('admin.email_search.unmark_abuser') }}"
++        <form action="{{ url_for('email_search.unmark_abuser') }}"
+@@ -512 +512 @@
+-          <form action="{{ url_for('admin.email_search.delete_partner_link') }}"
++          <form action="{{ url_for('email_search.delete_partner_link') }}"
+@@ -582 +582 @@
+-        <form action="{{ url_for('admin.email_search.delete_user') }}"
++        <form action="{{ url_for('email_search.delete_user') }}"
+@@ -650 +650 @@
+-        <form action="{{ url_for('admin.email_search.update_subdomain_quota') }}"
++        <form action="{{ url_for('email_search.update_subdomain_quota') }}"
+@@ -686 +686 @@
+-        <form action="{{ url_for('admin.email_search.update_directory_quota') }}"
++        <form action="{{ url_for('email_search.update_directory_quota') }}"
+@@ -767 +767 @@
+-          <form action="{{ url_for('admin.email_search.toggle_alias_status') }}"
++          <form action="{{ url_for('email_search.toggle_alias_status') }}"
+@@ -830 +830 @@
+-          <form action="{{ url_for('admin.email_search.toggle_alias_status') }}"
++          <form action="{{ url_for('email_search.toggle_alias_status') }}"
+@@ -892 +892 @@
+-        <form action="{{ url_for('admin.email_search.delete_alias') }}"
++        <form action="{{ url_for('email_search.delete_alias') }}"
+@@ -1065 +1065 @@
+-          <form action="{{ url_for('admin.email_search.update_subdomain_quota') }}"
++          <form action="{{ url_for('email_search.update_subdomain_quota') }}"
+@@ -1088 +1088 @@
+-          <form action="{{ url_for('admin.email_search.update_directory_quota') }}"
++          <form action="{{ url_for('email_search.update_directory_quota') }}"
+@@ -1244 +1244 @@
+-                      <form action="{{ url_for('admin.email_search.set_default_mailbox') }}"
++                      <form action="{{ url_for('email_search.set_default_mailbox') }}"
+@@ -1288 +1288 @@
+-                      <form action="{{ url_for('admin.email_search.admin_reenable_mailbox') }}"
++                      <form action="{{ url_for('email_search.admin_reenable_mailbox') }}"
+@@ -1339 +1339 @@
+-                      <form action="{{ url_for('admin.email_search.send_mailbox_disable_warning') }}"
++                      <form action="{{ url_for('email_search.send_mailbox_disable_warning') }}"
+@@ -1388 +1388 @@
+-                      <form action="{{ url_for('admin.email_search.admin_disable_mailbox') }}"
++                      <form action="{{ url_for('email_search.admin_disable_mailbox') }}"
+@@ -1822 +1822 @@
+-                    <a href="{{ url_for('admin.custom_domain_search.index', query=domain.domain) }}">{{ domain.domain }}</a>{{ copy_btn(domain.domain) }}
++                    <a href="{{ url_for('custom_domain_search.index', query=domain.domain) }}">{{ domain.domain }}</a>{{ copy_btn(domain.domain) }}
+--- a/templates/admin/mailbox_domain_search.html
++++ b/templates/admin/mailbox_domain_search.html
+@@ -28 +28 @@
+-          <a href="{{ url_for('admin.email_search.index', query=user.email) }}">{{ user.email }}</a>
++          <a href="{{ url_for('email_search.index', query=user.email) }}">{{ user.email }}</a>
+@@ -68 +68 @@
+-                action="{{ url_for('admin.email_search.update_subdomain_quota') }}"
++                action="{{ url_for('email_search.update_subdomain_quota') }}"
+@@ -92 +92 @@
+-                  action="{{ url_for('admin.email_search.delete_partner_link') }}"
++                  action="{{ url_for('email_search.delete_partner_link') }}"
+@@ -107 +107 @@
+-                  action="{{ url_for('admin.email_search.stop_user_deletion') }}"
++                  action="{{ url_for('email_search.stop_user_deletion') }}"
diff --git a/pkgs/by-name/si/simplelogin/oauth-blueprint-name.patch b/pkgs/by-name/si/simplelogin/oauth-blueprint-name.patch
new file mode 100644
index 000000000000..8e6bbe5a428e
--- /dev/null
+++ b/pkgs/by-name/si/simplelogin/oauth-blueprint-name.patch
@@ -0,0 +1,5 @@
+--- a/simplelogin_app.py
++++ b/simplelogin_app.py
+@@ -211 +211 @@
+-    app.register_blueprint(oauth_bp, url_prefix="/oauth2")
++    app.register_blueprint(oauth_bp, url_prefix="/oauth2", name="oauth2")
diff --git a/pkgs/by-name/si/simplelogin/package.nix b/pkgs/by-name/si/simplelogin/package.nix
new file mode 100644
index 000000000000..f0971a48b9b6
--- /dev/null
+++ b/pkgs/by-name/si/simplelogin/package.nix
@@ -0,0 +1,235 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
+  python3,
+  makeBinaryWrapper,
+  writeText,
+}:
+
+let
+  alembicConfig = writeText "simplelogin-alembic.ini" ''
+    [alembic]
+    script_location = %(here)s/migrations
+
+    [loggers]
+    keys = root,sqlalchemy,alembic
+
+    [handlers]
+    keys = console
+
+    [formatters]
+    keys = generic
+
+    [logger_root]
+    level = WARN
+    handlers = console
+    qualname =
+
+    [logger_sqlalchemy]
+    level = WARN
+    handlers =
+    qualname = sqlalchemy.engine
+
+    [logger_alembic]
+    level = INFO
+    handlers =
+    qualname = alembic
+
+    [handler_console]
+    class = StreamHandler
+    args = (sys.stderr,)
+    level = NOTSET
+    formatter = generic
+
+    [formatter_generic]
+    format = %(levelname)-5.5s [%(name)s] %(message)s
+    datefmt = %H:%M:%S
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "simplelogin";
+  version = "4.82.4";
+
+  src = fetchFromGitHub {
+    owner = "simple-login";
+    repo = "app";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0pZSf+A1MIGZx4lKpUatoaJIM3RYrXagt5k+GTjtCYQ=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.wrapPython
+    makeBinaryWrapper
+  ];
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  pythonDeps = with python3.pkgs; [
+    aiosmtpd
+    aiospamc
+    alembic
+    arrow
+    attrs
+    bcrypt
+    blinker
+    boto3
+    cachetools
+    cbor2
+    coloredlogs
+    cryptography
+    deprecated
+    dkimpy
+    dnspython
+    email-validator
+    facebook-sdk
+    flanker
+    flask
+    flask-admin
+    flask-cors
+    flask-debugtoolbar
+    flask-debugtoolbar-sqlalchemy
+    flask-limiter
+    flask-login
+    flask-migrate
+    flask-profiler
+    flask-wtf
+    gevent
+    google-api-python-client
+    google-auth-httplib2
+    gunicorn
+    ipython
+    itsdangerous
+    jwcrypto
+    limits
+    markupsafe
+    memory-profiler
+    newrelic
+    newrelic-telemetry-sdk
+    pgpy
+    phpserialize
+    psycopg2
+    pycryptodome
+    pyjwt
+    pyopenssl
+    pyotp
+    pyre2
+    pyspf
+    python-dateutil
+    python-dotenv
+    python-gnupg
+    redis
+    requests
+    requests-oauthlib
+    sentry-sdk
+    sl-pgp
+    sqlalchemy
+    sqlalchemy-utils
+    standard-imghdr
+    strictyaml
+    tldextract
+    twilio
+    unidecode
+    watchtower
+    webauthn
+    werkzeug
+    wtforms
+    yacron
+  ];
+
+  pythonPath = finalAttrs.pythonDeps;
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    postPatch = "cd static";
+    hash = "sha256-qLi0qZqInMUV3yaWQ2YvZ4UTfVFvkFwzRb2l/L01/fs=";
+  };
+
+  static = stdenv.mkDerivation {
+    pname = "${finalAttrs.pname}-static";
+    inherit (finalAttrs) version src npmDeps;
+    npmRoot = "static";
+
+    nativeBuildInputs = [
+      nodejs
+      npmHooks.npmConfigHook
+    ];
+
+    installPhase = ''
+      runHook preInstall
+      cp -r . $out
+      runHook postInstall
+    '';
+  };
+
+  patches = [
+    ./re2-fallback.patch
+    ./sqlalchemy-2-unmapped-annotation.patch
+    ./sqlalchemy-2-migration.patch
+    ./sqlalchemy-2-runtime-exec.patch
+    ./upload-dir.patch
+    ./wtforms-email-field.patch
+    ./oauth-blueprint-name.patch
+    ./flask-admin-theme.patch
+    ./flask-blueprint-endpoints.patch
+    ./arrowtype-timestamp.patch
+    ./email-handler-listen-address.patch
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    wrapPythonPrograms
+
+    mkdir -p $out/share/${finalAttrs.pname} $out/bin
+    cp -r app commands docs events local_data migrations monitor proto scripts static tasks templates *.py $out/share/${finalAttrs.pname}/
+    rm -rf $out/share/${finalAttrs.pname}/static
+    ln -s ${finalAttrs.static} $out/share/${finalAttrs.pname}/static
+    cp ${alembicConfig} $out/share/${finalAttrs.pname}/alembic.ini
+
+    for bin in web db-upgrade init-app email-handler job-runner event-listener monitoring; do
+      case $bin in
+        web) flag="-m gunicorn.app.wsgiapp wsgi:app" ;;
+        db-upgrade) flag="-m alembic -c alembic.ini upgrade head" ;;
+        init-app) flag="init_app.py" ;;
+        email-handler) flag="email_handler.py" ;;
+        job-runner) flag="job_runner.py" ;;
+        event-listener) flag="event_listener.py" ;;
+        monitoring) flag="monitoring.py" ;;
+      esac
+      makeWrapper ${python3.interpreter} $out/bin/${finalAttrs.pname}-$bin \
+        --add-flags "$flag" \
+        $extra \
+        --set PYTHONPATH "$out/share/${finalAttrs.pname}:$program_PYTHONPATH" \
+        --chdir "$out/share/${finalAttrs.pname}"
+      unset extra flag
+    done
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    pythonPath = python3.pkgs.makePythonPath finalAttrs.pythonDeps;
+  };
+
+  meta = {
+    description = "Email alias service for self-hosting";
+    longDescription = ''
+      SimpleLogin is an open-source email alias solution to protect your real
+      email address. It lets you generate unique aliases that forward email to
+      your real mailbox, keeping your identity private.
+    '';
+    homepage = "https://github.com/simple-login/app";
+    changelog = "https://github.com/simple-login/app/blob/v${finalAttrs.version}/CHANGELOG";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "simplelogin-web";
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
diff --git a/pkgs/by-name/si/simplelogin/re2-fallback.patch b/pkgs/by-name/si/simplelogin/re2-fallback.patch
new file mode 100644
index 000000000000..979255e59031
--- /dev/null
+++ b/pkgs/by-name/si/simplelogin/re2-fallback.patch
@@ -0,0 +1,57 @@
+diff --git a/app/dashboard/views/referral.py b/app/dashboard/views/referral.py
+index a123456..b123456 100644
+--- a/app/dashboard/views/referral.py
++++ b/app/dashboard/views/referral.py
+@@ -1,4 +1,7 @@
+-import re2 as re
++try:
++    import re2 as re
++except ImportError:
++    import re
+ from flask import render_template, request, flash, redirect, url_for
+ from flask_login import login_required, current_user
+ 
+diff --git a/app/email_utils.py b/app/email_utils.py
+index a123456..b123456 100644
+--- a/app/email_utils.py
++++ b/app/email_utils.py
+@@ -21,3 +21,6 @@ import arrow
+ import dkim
+-import re2 as re
++try:
++    import re2 as re
++except ImportError:
++    import re
+ import sentry_sdk
+ import spf
+diff --git a/app/regex_utils.py b/app/regex_utils.py
+index a123456..b123456 100644
+--- a/app/regex_utils.py
++++ b/app/regex_utils.py
+@@ -1,6 +1,9 @@
+ import re
+ 
+-import re2
++try:
++    import re2
++except ImportError:
++    import re as re2
+ 
+ from app.log import LOG
+ 
+diff --git a/app/spamassassin_utils.py b/app/spamassassin_utils.py
+index a123456..b123456 100644
+--- a/app/spamassassin_utils.py
++++ b/app/spamassassin_utils.py
+@@ -8,7 +8,10 @@ import logging
+ import socket
+ from io import BytesIO
+ 
+-import re2 as re
++try:
++    import re2 as re
++except ImportError:
++    import re
+ import select
+ 
+ from app.log import LOG
diff --git a/pkgs/by-name/si/simplelogin/sqlalchemy-2-migration.patch b/pkgs/by-name/si/simplelogin/sqlalchemy-2-migration.patch
new file mode 100644
index 000000000000..6893c3b30df0
--- /dev/null
+++ b/pkgs/by-name/si/simplelogin/sqlalchemy-2-migration.patch
@@ -0,0 +1,11 @@
+diff --git a/migrations/versions/2021_080409_9014cca7097c_.py b/migrations/versions/2021_080409_9014cca7097c_.py
+--- a/migrations/versions/2021_080409_9014cca7097c_.py
++++ b/migrations/versions/2021_080409_9014cca7097c_.py
+@@ -18,0 +19 @@
++from sqlalchemy import text
+@@ -28 +29 @@
+-    session.execute("""
++    session.execute(text("""
+@@ -31 +32 @@
+-    """)
++    """))
diff --git a/pkgs/by-name/si/simplelogin/sqlalchemy-2-runtime-exec.patch b/pkgs/by-name/si/simplelogin/sqlalchemy-2-runtime-exec.patch
new file mode 100644
index 000000000000..982f53d9af97
--- /dev/null
+++ b/pkgs/by-name/si/simplelogin/sqlalchemy-2-runtime-exec.patch
@@ -0,0 +1,402 @@
+--- a/monitoring.py
++++ b/monitoring.py
+@@ -6,6 +6,7 @@
+ 
+ import arrow
+ import newrelic.agent
++from sqlalchemy import text
+ 
+ from app.models import JobState
+ from app.config import JOB_MAX_ATTEMPTS, JOB_TAKEN_RETRY_WAIT_MINS
+@@ -90,7 +91,7 @@
+ @newrelic.agent.background_task()
+ def log_nb_db_connection():
+     # get the number of connections to the DB
+-    r = Session.execute("select count(*) from pg_stat_activity;")
++    r = Session.execute(text("select count(*) from pg_stat_activity;"))
+     nb_connection = list(r)[0][0]
+ 
+     LOG.d("number of db connections %s", nb_connection)
+@@ -101,7 +102,10 @@
+ def log_nb_db_connection_by_app_name():
+     # get the number of connections to the DB
+     rows = Session.execute(
+-        "SELECT application_name, count(datid) FROM pg_stat_activity group by application_name"
++        text(
++            "SELECT application_name, count(datid) FROM pg_stat_activity "
++            "group by application_name"
++        )
+     )
+     for row in rows:
+         if row[0].find("sl-") == 0:
+@@ -113,7 +117,7 @@
+ 
+ @newrelic.agent.background_task()
+ def log_pending_to_process_events():
+-    r = Session.execute("select count(*) from sync_event WHERE taken_time IS NULL;")
++    r = Session.execute(text("select count(*) from sync_event WHERE taken_time IS NULL;"))
+     events_pending = list(r)[0][0]
+ 
+     LOG.d("number of events pending to process %s", events_pending)
+@@ -126,12 +130,14 @@
+ def log_events_pending_dead_letter():
+     since = arrow.now().shift(minutes=-10).datetime
+     r = Session.execute(
+-        """
+-        SELECT COUNT(*)
+-        FROM sync_event
+-        WHERE (taken_time IS NOT NULL AND taken_time < :since)
+-           OR (taken_time IS NULL AND created_at < :since)
+-        """,
++        text(
++            """
++            SELECT COUNT(*)
++            FROM sync_event
++            WHERE (taken_time IS NOT NULL AND taken_time < :since)
++               OR (taken_time IS NULL AND created_at < :since)
++            """
++        ),
+         {"since": since},
+     )
+     events_pending = list(r)[0][0]
+@@ -145,11 +151,13 @@
+ @newrelic.agent.background_task()
+ def log_failed_events():
+     r = Session.execute(
+-        """
+-        SELECT COUNT(*)
+-        FROM sync_event
+-        WHERE retry_count >= 10;
+-        """,
++        text(
++            """
++            SELECT COUNT(*)
++            FROM sync_event
++            WHERE retry_count >= 10;
++            """
++        ),
+     )
+     failed_events = list(r)[0][0]
+ 
+@@ -169,14 +177,16 @@
+ @newrelic.agent.background_task()
+ def log_failed_jobs():
+     r = Session.execute(
+-        """
+-        SELECT COUNT(*)
+-        FROM job
+-        WHERE (
+-            state = :error_state
+-            OR (state = :taken_state AND attempts >= :max_attempts)
+-        )
+-        """,
++        text(
++            """
++            SELECT COUNT(*)
++            FROM job
++            WHERE (
++                state = :error_state
++                OR (state = :taken_state AND attempts >= :max_attempts)
++            )
++            """
++        ),
+         {
+             "error_state": JobState.error.value,
+             "taken_state": JobState.taken.value,
+--- a/cron.py
++++ b/cron.py
+@@ -108,7 +108,7 @@
+ 
+     total_deleted = 0
+     batch_size = 500
+-    Session.execute("set session statement_timeout=30000").rowcount
++    Session.execute(text("set session statement_timeout=30000")).rowcount
+     queries_done = 0
+     cutoff_time = arrow.now().shift(days=-14)
+     rows_to_delete = EmailLog.filter(EmailLog.created_at < cutoff_time).count()
+@@ -1104,7 +1104,7 @@
+ 
+     LOG.d("Getting the list of users to skip")
+     query = "select u.id, count(a.id) from users u, alias a where a.user_id=u.id group by u.id having count(a.id) > :max_alias"
+-    rows = Session.execute(query, {"max_alias": config.HIBP_MAX_ALIAS_CHECK})
++    rows = Session.execute(text(query), {"max_alias": config.HIBP_MAX_ALIAS_CHECK})
+     user_ids = [row[0] for row in rows]
+     LOG.d("Got %d users to skip" % len(user_ids))
+ 
+--- a/job_runner.py
++++ b/job_runner.py
+@@ -8,6 +8,7 @@
+ import arrow
+ import newrelic.agent
+ import time
++from sqlalchemy import text
+ from sqlalchemy.exc import IntegrityError
+ from sqlalchemy.orm import Query
+ from sqlalchemy.orm.exc import ObjectDeletedError
+@@ -360,7 +361,7 @@
+         "taken_before_time": taken_before_time.datetime,
+     }
+     try:
+-        res = Session.execute(sql, args)
++        res = Session.execute(text(sql), args)
+         Session.commit()
+     except ObjectDeletedError:
+         return False
+--- a/commands/replace_noreply_in_contacts.py
++++ b/commands/replace_noreply_in_contacts.py
+@@ -2,6 +2,7 @@
+ import argparse
+ import time
+ 
++from sqlalchemy import text
+ 
+ from app.email_utils import generate_reply_email, get_noreply_email
+ from app.email_validation import is_valid_email
+@@ -25,7 +26,8 @@
+ print(f"Replacing contacts with reply_email={_noreply_email}")
+ while True:
+     rows = Session.execute(
+-        el_query, {"last_id": last_id, "reply_email": _noreply_email, "step": step}
++        text(el_query),
++        {"last_id": last_id, "reply_email": _noreply_email, "step": step},
+     )
+     loop_updated = 0
+     for row in rows:
+@@ -42,7 +44,8 @@
+             f"Replacing contact {contact_id} with {website_email} reply_email for {reply_email}"
+         )
+         Session.execute(
+-            update_query, {"contact_id": row[0], "reply_email": reply_email}
++            text(update_query),
++            {"contact_id": row[0], "reply_email": reply_email},
+         )
+         Session.commit()
+         updated += 1
+--- a/commands/alias_partner_set_flag_and_clear_note.py
++++ b/commands/alias_partner_set_flag_and_clear_note.py
+@@ -2,7 +2,7 @@
+ import argparse
+ import time
+ 
+-from sqlalchemy import func
++from sqlalchemy import func, text
+ from app.models import Alias
+ from app.db import Session
+ 
+@@ -28,7 +28,7 @@
+ start_time = time.time()
+ for batch_start in range(alias_id_start, max_alias_id, step):
+     rows_done = Session.execute(
+-        alias_query,
++        text(alias_query),
+         {
+             "start": batch_start,
+             "end": batch_start + step,
+--- a/commands/recalculate_user_flag_alias_create_from_partner.py
++++ b/commands/recalculate_user_flag_alias_create_from_partner.py
+@@ -2,7 +2,7 @@
+ import argparse
+ import time
+ 
+-from sqlalchemy import func
++from sqlalchemy import func, text
+ from app.models import Alias, User
+ from app.db import Session
+ 
+@@ -28,7 +28,7 @@
+ start_time = time.time()
+ for batch_start in range(user_id_start, max_user_id, step):
+     rows = Session.execute(
+-        el_query,
++        text(el_query),
+         {
+             "start": batch_start,
+             "end": batch_start + step,
+@@ -38,7 +38,7 @@
+     for row in rows:
+         if row[1] > 0:
+             Session.execute(
+-                user_update_query,
++                text(user_update_query),
+                 {"user_id": row[0], "user_flag": User.FLAG_CREATED_ALIAS_FROM_PARTNER},
+             )
+             Session.commit()
+--- a/commands/mark_aliases_as_partner_created.py
++++ b/commands/mark_aliases_as_partner_created.py
+@@ -2,7 +2,7 @@
+ import argparse
+ import time
+ 
+-from sqlalchemy import func
++from sqlalchemy import func, text
+ 
+ from app.models import Alias, SLDomain
+ from app.db import Session
+@@ -34,7 +34,7 @@
+ start_time = time.time()
+ for batch_start in range(alias_id_start, max_alias_id, step):
+     updated += Session.execute(
+-        sql,
++        text(sql),
+         {
+             "start": batch_start,
+             "end": batch_start + step,
+--- a/commands/backfill_email_log.py
++++ b/commands/backfill_email_log.py
+@@ -2,7 +2,7 @@
+ import argparse
+ import time
+ 
+-from sqlalchemy import func
++from sqlalchemy import func, text
+ from app.models import Alias
+ from app.db import Session
+ 
+@@ -27,9 +27,11 @@
+ updated = 0
+ start_time = time.time()
+ for batch_start in range(alias_id_start, max_alias_id, step):
+-    rows = Session.execute(el_query, {"start": batch_start, "end": batch_start + step})
++    rows = Session.execute(
++        text(el_query), {"start": batch_start, "end": batch_start + step}
++    )
+     for row in rows:
+-        Session.execute(alias_query, {"alias_id": row[0], "el_id": row[1]})
++        Session.execute(text(alias_query), {"alias_id": row[0], "el_id": row[1]})
+         Session.commit()
+         updated += 1
+     elapsed = time.time() - start_time
+--- a/commands/find_abuser_by_domain.py
++++ b/commands/find_abuser_by_domain.py
+@@ -2,7 +2,7 @@
+ import sys
+ import time
+ 
+-from sqlalchemy import func
++from sqlalchemy import func, text
+ 
+ from app.abuser_audit_log_utils import emit_abuser_audit_log, AbuserAuditLogAction
+ from app.db import Session
+@@ -61,7 +61,7 @@
+     LOG.i("Users will NOT be marked as abusers")
+ for batch_start in range(user_id_start, max_user_id, step):
+     rows = Session.execute(
+-        sql,
++        text(sql),
+         {
+             "start": batch_start,
+             "end": batch_start + step,
+--- a/app/models.py
++++ b/app/models.py
+@@ -1796,7 +1796,7 @@
+         last_email_log_id UPDATE.
+         """
+         Session.execute(
+-            "SELECT id FROM alias WHERE id = :alias_id FOR UPDATE",
++            text("SELECT id FROM alias WHERE id = :alias_id FOR UPDATE"),
+             {"alias_id": alias_id},
+         )
+ 
+@@ -2373,7 +2373,7 @@
+         if "alias_id" in kwargs:
+             sql = "UPDATE alias SET last_email_log_id = :el_id WHERE id = :alias_id"
+             Session.execute(
+-                sql, {"el_id": email_log.id, "alias_id": kwargs["alias_id"]}
++                text(sql), {"el_id": email_log.id, "alias_id": kwargs["alias_id"]}
+             )
+         if commit:
+             Session.commit()
+@@ -4156,7 +4156,7 @@
+                 args["taken_older_than"] = allow_taken_older_than.datetime
+             sql_taken_condition = "({})".format(" OR ".join(taken_condition))
+             sql = f"UPDATE sync_event SET taken_time = :taken_time WHERE id = :sync_event_id AND {sql_taken_condition}"
+-            res = Session.execute(sql, args)
++            res = Session.execute(text(sql), args)
+             Session.commit()
+         except ObjectDeletedError:
+             return False
+--- a/app/events/event_dispatcher.py
++++ b/app/events/event_dispatcher.py
+@@ -1,6 +1,7 @@
+ from abc import ABC, abstractmethod
+ 
+ import newrelic.agent
++from sqlalchemy import text
+ 
+ from app import config
+ from app.db import Session
+@@ -23,7 +24,7 @@
+ class PostgresDispatcher(Dispatcher):
+     def send(self, event: bytes):
+         instance = SyncEvent.create(content=event, flush=True)
+-        Session.execute(f"NOTIFY {NOTIFICATION_CHANNEL}, '{instance.id}';")
++        Session.execute(text(f"NOTIFY {NOTIFICATION_CHANNEL}, '{instance.id}';"))
+ 
+     @staticmethod
+     def get():
+--- a/app/dashboard/views/alias_contact_manager.py
++++ b/app/dashboard/views/alias_contact_manager.py
+@@ -104,18 +104,10 @@
+     sub = (
+         Session.query(
+             Contact.id,
+-            func.sum(case([(EmailLog.is_reply, 1)], else_=0)).label("nb_reply"),
++            func.sum(case((EmailLog.is_reply, 1), else_=0)).label("nb_reply"),
+             func.sum(
+                 case(
+-                    [
+-                        (
+-                            and_(
+-                                EmailLog.is_reply.is_(False),
+-                                EmailLog.blocked.is_(False),
+-                            ),
+-                            1,
+-                        )
+-                    ],
++                    (and_(EmailLog.is_reply.is_(False), EmailLog.blocked.is_(False)), 1),
+                     else_=0,
+                 )
+             ).label("nb_forward"),
+@@ -166,10 +158,8 @@
+         q = q.filter(Contact.id == contact_id)
+ 
+     latest_activity = case(
+-        [
+-            (EmailLog.created_at > Contact.created_at, EmailLog.created_at),
+-            (EmailLog.created_at < Contact.created_at, Contact.created_at),
+-        ],
++        (EmailLog.created_at > Contact.created_at, EmailLog.created_at),
++        (EmailLog.created_at < Contact.created_at, Contact.created_at),
+         else_=Contact.created_at,
+     )
+     q = (
+--- a/app/api/serializer.py
++++ b/app/api/serializer.py
+@@ -334,24 +334,16 @@
+     alias_activity_subquery = (
+         Session.query(
+             Alias.id,
+-            func.sum(case([(EmailLog.is_reply, 1)], else_=0)).label("nb_reply"),
++            func.sum(case((EmailLog.is_reply, 1), else_=0)).label("nb_reply"),
+             func.sum(
+                 case(
+-                    [(and_(EmailLog.is_reply.is_(False), EmailLog.blocked), 1)],
++                    (and_(EmailLog.is_reply.is_(False), EmailLog.blocked), 1),
+                     else_=0,
+                 )
+             ).label("nb_blocked"),
+             func.sum(
+                 case(
+-                    [
+-                        (
+-                            and_(
+-                                EmailLog.is_reply.is_(False),
+-                                EmailLog.blocked.is_(False),
+-                            ),
+-                            1,
+-                        )
+-                    ],
++                    (and_(EmailLog.is_reply.is_(False), EmailLog.blocked.is_(False)), 1),
+                     else_=0,
+                 )
+             ).label("nb_forward"),
diff --git a/pkgs/by-name/si/simplelogin/sqlalchemy-2-unmapped-annotation.patch b/pkgs/by-name/si/simplelogin/sqlalchemy-2-unmapped-annotation.patch
new file mode 100644
index 000000000000..d215b8726df1
--- /dev/null
+++ b/pkgs/by-name/si/simplelogin/sqlalchemy-2-unmapped-annotation.patch
@@ -0,0 +1,13 @@
+--- a/app/models.py
++++ b/app/models.py
+@@ -2062,6 +2062,10 @@
+ class Contact(Base, ModelMixin):
+     """
+     Store configuration of sender (website-email) and alias.
+     """
++    # This transient annotation is accepted by SQLAlchemy 1.3 but needs an
++    # explicit opt-in with SQLAlchemy 2.
++    __allow_unmapped__ = True
++
+ 
+     MAX_NAME_LENGTH = 512
diff --git a/pkgs/by-name/si/simplelogin/upload-dir.patch b/pkgs/by-name/si/simplelogin/upload-dir.patch
new file mode 100644
index 000000000000..22a3428ed16f
--- /dev/null
+++ b/pkgs/by-name/si/simplelogin/upload-dir.patch
@@ -0,0 +1,12 @@
+--- a/app/config.py
++++ b/app/config.py
+@@ -355,6 +355,8 @@
+ if LOCAL_FILE_UPLOAD:
+     print("Upload files to local dir")
+-    UPLOAD_DIR = os.path.join(ROOT_DIR, "static/upload")
++    UPLOAD_DIR = os.environ.get(
++        "LOCAL_FILE_UPLOAD_DIR", os.path.join(ROOT_DIR, "static/upload")
++    )
+     if not os.path.exists(UPLOAD_DIR):
+         print("Create upload dir")
+         os.makedirs(UPLOAD_DIR)
diff --git a/pkgs/by-name/si/simplelogin/wtforms-email-field.patch b/pkgs/by-name/si/simplelogin/wtforms-email-field.patch
new file mode 100644
index 000000000000..4f9cae96bcfe
--- /dev/null
+++ b/pkgs/by-name/si/simplelogin/wtforms-email-field.patch
@@ -0,0 +1,11 @@
+diff --git a/app/dashboard/views/mailbox.py b/app/dashboard/views/mailbox.py
+--- a/app/dashboard/views/mailbox.py
++++ b/app/dashboard/views/mailbox.py
+@@ -8,7 +8,7 @@ from flask_wtf import FlaskForm
+ from itsdangerous import TimestampSigner
+ from wtforms import validators, IntegerField
+-from wtforms.fields.html5 import EmailField
++from wtforms.fields import EmailField
+ 
+ from app import parallel_limiter, mailbox_utils, user_settings
+ from app.config import MAILBOX_SECRET
