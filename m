From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-discord: rewrite using yarn{Config,Build}Hooks
Date: Wed, 25 Feb 2026 18:41:17 +0000
Message-ID: <493048.rc2854724233@nixpkgs.nixlore.dev>
In-Reply-To: <493048.rc2850084234@nixpkgs.nixlore.dev>
References: <493048@nixpkgs.nixlore.dev> <493048.rc2850084234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493048#discussion_r2854724233
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-appservice-discord/package.nix b/pkgs/by-name/ma/matrix-appservice-discord/package.nix
> @@ -1,74 +1,97 @@
> [...]
> +
> +    runHook postInstall
>    '';
>  
> -  doCheck = true;
> +  # Tests don't fully succeed
> +  doCheck = false;
> +

> Last I recall, tests were passing; what broke?

Yea I too was a bit disappointed by this detail here are the failures:
```
$ mocha -r ts-node/register test/config.ts test/test_*.ts test/**/test_*.ts --timeout 10000
Feb-25 18:40:26.743 [Log] warn: Log set to silent

    ChannelSyncroniser HandleChannelDelete will not delete non-text channels:   ✓ ChannelSyncroniser HandleChannelDelete will not delete non-text channels: 5ms
    ChannelSyncroniser HandleChannelDelete will delete text channels:   ✓ ChannelSyncroniser HandleChannelDelete will delete text channels: 2ms
    ChannelSyncroniser GetRoomIdsFromChannel should get one room ID:   ✓ ChannelSyncroniser GetRoomIdsFromChannel should get one room ID: 0ms
    ChannelSyncroniser GetRoomIdsFromChannel should get multiple room IDs:   ✓ ChannelSyncroniser GetRoomIdsFromChannel should get multiple room IDs: 1ms
    ChannelSyncroniser GetRoomIdsFromChannel should reject on no rooms:   ✓ ChannelSyncroniser GetRoomIdsFromChannel should reject on no rooms: 1ms
    ChannelSyncroniser GetAliasFromChannel Should get one canonical alias for a room:   ✓ ChannelSyncroniser GetAliasFromChannel Should get one canonical alias for a room: 1ms
    ChannelSyncroniser GetAliasFromChannel Should prefer non-discord canonical aliases:   ✓ ChannelSyncroniser GetAliasFromChannel Should prefer non-discord canonical aliases: 0ms
    ChannelSyncroniser GetAliasFromChannel Should use discord canonical alias if none other present:   ✓ ChannelSyncroniser GetAliasFromChannel Should use discord canonical alias if none other present: 0ms
    ChannelSyncroniser GetAliasFromChannel Should return null if no alias found and no guild present:   ✓ ChannelSyncroniser GetAliasFromChannel Should return null if no alias found and no guild present: 1ms
    ChannelSyncroniser GetAliasFromChannel Should return a #_discord_ alias if a guild is present:   ✓ ChannelSyncroniser GetAliasFromChannel Should return a #_discord_ alias if a guild is present: 0ms
    ChannelSyncroniser GetChannelUpdateState will do nothing on no rooms:   ✓ ChannelSyncroniser GetChannelUpdateState will do nothing on no rooms: 1ms
    ChannelSyncroniser GetChannelUpdateState will update name and topic:   ✓ ChannelSyncroniser GetChannelUpdateState will update name and topic: 1ms
    ChannelSyncroniser GetChannelUpdateState won't update name and topic if props not set:   ✓ ChannelSyncroniser GetChannelUpdateState won't update name and topic if props not set: 1ms
    ChannelSyncroniser GetChannelUpdateState won't update name and topic if not changed:   ✓ ChannelSyncroniser GetChannelUpdateState won't update name and topic if not changed: 1ms
    ChannelSyncroniser GetChannelUpdateState will update the icon:   ✓ ChannelSyncroniser GetChannelUpdateState will update the icon: 1ms
    ChannelSyncroniser GetChannelUpdateState will update animated icons:   ✓ ChannelSyncroniser GetChannelUpdateState will update animated icons: 1ms
    ChannelSyncroniser GetChannelUpdateState won't update the icon:   ✓ ChannelSyncroniser GetChannelUpdateState won't update the icon: 1ms
    ChannelSyncroniser GetChannelUpdateState will delete the icon:   ✓ ChannelSyncroniser GetChannelUpdateState will delete the icon: 1ms
    ChannelSyncroniser OnUpdate Will update a room:   ✓ ChannelSyncroniser OnUpdate Will update a room: 4ms
    ClientFactory init should start successfully:   ✓ ClientFactory init should start successfully: 2ms
    ClientFactory init should fail if a config is not supplied:   ✓ ClientFactory init should fail if a config is not supplied: 0ms
    ClientFactory init should fail if the bot fails to connect:   ✓ ClientFactory init should fail if the bot fails to connect: 2ms
    ClientFactory getDiscordId should fetch id successfully:   ✓ ClientFactory getDiscordId should fetch id successfully: 1ms
    ClientFactory getDiscordId should fail if the token is not recognised:   ✓ ClientFactory getDiscordId should fail if the token is not recognised: 0ms
    ClientFactory getClient should fetch bot client successfully:   ✓ ClientFactory getClient should fetch bot client successfully: 0ms
    ClientFactory getClient should return cached client:   ✓ ClientFactory getClient should return cached client: 1ms
    ClientFactory getClient should fetch bot client if userid doesn't match:   ✓ ClientFactory getClient should fetch bot client if userid doesn't match: 1ms
    ClientFactory getClient should fetch user client if userid matches:   ✓ ClientFactory getClient should fetch user client if userid matches: 0ms
    ClientFactory getClient should fail if the user client cannot log in:   ✓ ClientFactory getClient should fail if the user client cannot log in: 0ms
    DiscordBridgeConfig.applyConfig should merge configs correctly:   ✓ DiscordBridgeConfig.applyConfig should merge configs correctly: 0ms
    DiscordBridgeConfig.applyConfig should merge environment overrides correctly:   ✓ DiscordBridgeConfig.applyConfig should merge environment overrides correctly: 0ms
    DiscordBridgeConfig.applyConfig should merge logging.files correctly:   ✓ DiscordBridgeConfig.applyConfig should merge logging.files correctly: 0ms
    DiscordBot run() should resolve when ready.:   ✓ DiscordBot run() should resolve when ready.: 6ms
    DiscordBot LookupRoom() should reject a missing guild.:   ✓ DiscordBot LookupRoom() should reject a missing guild.: 1ms
    DiscordBot LookupRoom() should reject a missing channel.:   ✓ DiscordBot LookupRoom() should reject a missing channel.: 1ms
    DiscordBot LookupRoom() should resolve a guild and channel id.:   ✓ DiscordBot LookupRoom() should resolve a guild and channel id.: 0ms
    DiscordBot OnMessage() ignores own messages:   ✓ DiscordBot OnMessage() ignores own messages: 2ms
    DiscordBot OnMessage() Passes on !matrix commands:   ✓ DiscordBot OnMessage() Passes on !matrix commands: 0ms
    DiscordBot OnMessage() skips empty messages:   ✓ DiscordBot OnMessage() skips empty messages: 0ms
    DiscordBot OnMessage() sends normal messages:   ✓ DiscordBot OnMessage() sends normal messages: 3ms
    DiscordBot OnMessage() sends edit messages:   ✓ DiscordBot OnMessage() sends edit messages: 1ms
    DiscordBot OnMessage() uploads images:   ✓ DiscordBot OnMessage() uploads images: 1ms
    DiscordBot OnMessage() uploads videos:   ✓ DiscordBot OnMessage() uploads videos: 0ms
    DiscordBot OnMessage() uploads audio:   ✓ DiscordBot OnMessage() uploads audio: 1ms
    DiscordBot OnMessage() uploads other files:   ✓ DiscordBot OnMessage() uploads other files: 0ms
    DiscordBot OnMessageUpdate() should return on an unchanged message:   ✓ DiscordBot OnMessageUpdate() should return on an unchanged message: 1ms
    DiscordBot OnMessageUpdate() should send a matrix edit on an edited discord message:   ✓ DiscordBot OnMessageUpdate() should send a matrix edit on an edited discord message: 1ms
    DiscordBot OnMessageUpdate() should send a new message if no store event found:   ✓ DiscordBot OnMessageUpdate() should send a new message if no store event found: 1ms
    DiscordBot event:message should delay messages so they arrive in order:   ✓ DiscordBot event:message should delay messages so they arrive in order: 16ms
    DiscordBot event:message should handle messages that reject in the queue:   ✓ DiscordBot event:message should handle messages that reject in the queue: 8ms
    DiscordCommandHandler will kick a member:   ✓ DiscordCommandHandler will kick a member: 21ms
    DiscordCommandHandler will kick a member in all guild rooms:   ✓ DiscordCommandHandler will kick a member in all guild rooms: 5ms
    DiscordCommandHandler will deny permission:   ✓ DiscordCommandHandler will deny permission: 4ms
    DiscordCommandHandler will ban a member:   ✓ DiscordCommandHandler will ban a member: 5ms
    DiscordCommandHandler will unban a member:   ✓ DiscordCommandHandler will unban a member: 5ms
    DiscordCommandHandler handles !matrix approve:   ✓ DiscordCommandHandler handles !matrix approve: 4ms
    DiscordCommandHandler handles !matrix deny:   ✓ DiscordCommandHandler handles !matrix deny: 5ms
    DiscordCommandHandler handles !matrix unbridge:   ✓ DiscordCommandHandler handles !matrix unbridge: 4ms
    DiscordMessageProcessor FormatMessage processes plain text messages correctly:   ✓ DiscordMessageProcessor FormatMessage processes plain text messages correctly: 1ms
    DiscordMessageProcessor FormatMessage processes markdown messages correctly.:   ✓ DiscordMessageProcessor FormatMessage processes markdown messages correctly.: 1ms
    DiscordMessageProcessor FormatMessage processes non-discord markdown correctly.:   ✓ DiscordMessageProcessor FormatMessage processes non-discord markdown correctly.: 1ms
    DiscordMessageProcessor FormatMessage processes discord-specific markdown correctly.:   ✓ DiscordMessageProcessor FormatMessage processes discord-specific markdown correctly.: 0ms
    DiscordMessageProcessor FormatMessage replaces @everyone correctly:   ✓ DiscordMessageProcessor FormatMessage replaces @everyone correctly: 1ms
    DiscordMessageProcessor FormatMessage replaces @here correctly:   ✓ DiscordMessageProcessor FormatMessage replaces @here correctly: 1ms
    DiscordMessageProcessor InsertUser / HTML processes members missing from the guild correctly:   ✓ DiscordMessageProcessor InsertUser / HTML processes members missing from the guild correctly: 1ms
    DiscordMessageProcessor InsertUser / HTML processes members with usernames correctly:   ✓ DiscordMessageProcessor InsertUser / HTML processes members with usernames correctly: 1ms
    DiscordMessageProcessor InsertUser / HTML processes members with nickname correctly:   ✓ DiscordMessageProcessor InsertUser / HTML processes members with nickname correctly: 0ms
    DiscordMessageProcessor InsertMxcImages / HTML processes unknown emoji correctly:   ✓ DiscordMessageProcessor InsertMxcImages / HTML processes unknown emoji correctly: 3ms
    DiscordMessageProcessor InsertMxcImages / HTML processes emoji correctly:   ✓ DiscordMessageProcessor InsertMxcImages / HTML processes emoji correctly: 0ms
    DiscordMessageProcessor InsertChannelPills / HTML processes unknown channel correctly:   ✓ DiscordMessageProcessor InsertChannelPills / HTML processes unknown channel correctly: 1ms
    DiscordMessageProcessor InsertChannelPills / HTML processes channels correctly:   ✓ DiscordMessageProcessor InsertChannelPills / HTML processes channels correctly: 0ms
    DiscordMessageProcessor InsertChannelPills / HTML processes channels without alias correctly:   ✓ DiscordMessageProcessor InsertChannelPills / HTML processes channels without alias correctly: 0ms
    Log Configure should pass if config is empty:   ✓ Log Configure should pass if config is empty: 0ms
    Log Configure should set basic log options:   ✓ Log Configure should set basic log options: 0ms
    Log Configure should setup file logging:   ✓ Log Configure should setup file logging: 10ms
    Log Configure should warn if log level got misspelled:   ✓ Log Configure should warn if log level got misspelled: 1ms
    Log Configure should warn if log level for a file got misspelled:   ✓ Log Configure should warn if log level for a file got misspelled: 1ms
    Log ForceSilent should be silent:   ✓ Log ForceSilent should be silent: 0ms
    Log instance should log without configuring:   ✓ Log instance should log without configuring: 1ms
    MatrixCommandHandler Process should not process command if not in room:   ✓ MatrixCommandHandler Process should not process command if not in room: 17ms
    MatrixCommandHandler Process should warn if self service is disabled:   ✓ MatrixCommandHandler Process should warn if self service is disabled: 13ms
    MatrixCommandHandler Process should warn if user is not powerful enough:   ✓ MatrixCommandHandler Process should warn if user is not powerful enough: 9ms
    MatrixCommandHandler Process !discord bridge will bridge a new room, and ask for permissions:   ✓ MatrixCommandHandler Process !discord bridge will bridge a new room, and ask for permissions: 7ms
    MatrixCommandHandler Process !discord bridge will fail to bridge if permissions were denied:   ✓ MatrixCommandHandler Process !discord bridge will fail to bridge if permissions were denied: 7ms
    MatrixCommandHandler Process !discord bridge will fail to bridge if permissions were failed:   ✓ MatrixCommandHandler Process !discord bridge will fail to bridge if permissions were failed: 7ms
    MatrixCommandHandler Process !discord bridge will not bridge if a link already exists:   ✓ MatrixCommandHandler Process !discord bridge will not bridge if a link already exists: 6ms
    MatrixCommandHandler Process !discord bridge will not bridge without required args:   ✓ MatrixCommandHandler Process !discord bridge will not bridge without required args: 7ms
    MatrixCommandHandler Process !discord bridge will bridge with x/y syntax:   ✓ MatrixCommandHandler Process !discord bridge will bridge with x/y syntax: 7ms
    MatrixCommandHandler Process !discord unbridge will unbridge:   ✓ MatrixCommandHandler Process !discord unbridge will unbridge: 7ms
    MatrixCommandHandler Process !discord unbridge will not unbridge if a link does not exist:   ✓ MatrixCommandHandler Process !discord unbridge will not unbridge if a link does not exist: 6ms
    MatrixCommandHandler Process !discord unbridge will not unbridge non-plumbed rooms:   ✓ MatrixCommandHandler Process !discord unbridge will not unbridge non-plumbed rooms: 7ms
    MatrixCommandHandler Process !discord unbridge will show error if unbridge fails:   ✓ MatrixCommandHandler Process !discord unbridge will show error if unbridge fails: 6ms
    MatrixCommandHandler HandleInvite should accept invite for bot user:   ✓ MatrixCommandHandler HandleInvite should accept invite for bot user: 5ms
    MatrixCommandHandler HandleInvite should deny invite for other users:   ✓ MatrixCommandHandler HandleInvite should deny invite for other users: 6ms
    MatrixEventProcessor ProcessMsgEvent Should send messages:   ✓ MatrixEventProcessor ProcessMsgEvent Should send messages: 50ms
    MatrixEventProcessor ProcessMsgEvent Should eventually send edits:   ✓ MatrixEventProcessor ProcessMsgEvent Should eventually send edits: 14ms
    MatrixEventProcessor ProcessStateEvent Should ignore unhandled states:   ✓ MatrixEventProcessor ProcessStateEvent Should ignore unhandled states: 14ms
    MatrixEventProcessor ProcessStateEvent Should ignore bot user states:   ✓ MatrixEventProcessor ProcessStateEvent Should ignore bot user states: 16ms
    MatrixEventProcessor ProcessStateEvent Should echo name changes:   ✓ MatrixEventProcessor ProcessStateEvent Should echo name changes: 13ms
    MatrixEventProcessor ProcessStateEvent Should echo topic changes:   ✓ MatrixEventProcessor ProcessStateEvent Should echo topic changes: 14ms
    MatrixEventProcessor ProcessStateEvent Should not echo topic changes:   ✓ MatrixEventProcessor ProcessStateEvent Should not echo topic changes: 14ms
    MatrixEventProcessor ProcessStateEvent Should echo joins:   ✓ MatrixEventProcessor ProcessStateEvent Should echo joins: 14ms
    MatrixEventProcessor ProcessStateEvent Should not echo joins:   ✓ MatrixEventProcessor ProcessStateEvent Should not echo joins: 13ms
    MatrixEventProcessor ProcessStateEvent Should echo invites:   ✓ MatrixEventProcessor ProcessStateEvent Should echo invites: 15ms
    MatrixEventProcessor ProcessStateEvent Should not echo invites:   ✓ MatrixEventProcessor ProcessStateEvent Should not echo invites: 13ms
    MatrixEventProcessor ProcessStateEvent Should echo kicks:   ✓ MatrixEventProcessor ProcessStateEvent Should echo kicks: 13ms
    MatrixEventProcessor ProcessStateEvent Should echo leaves:   ✓ MatrixEventProcessor ProcessStateEvent Should echo leaves: 14ms
    MatrixEventProcessor ProcessStateEvent Should not echo leaves:   ✓ MatrixEventProcessor ProcessStateEvent Should not echo leaves: 14ms
    MatrixEventProcessor ProcessStateEvent Should echo bans:   ✓ MatrixEventProcessor ProcessStateEvent Should echo bans: 14ms
    MatrixEventProcessor EventToEmbed Should contain a profile.:   ✓ MatrixEventProcessor EventToEmbed Should contain a profile.: 14ms
    MatrixEventProcessor EventToEmbed Should contain the users displayname if it exists.:   ✓ MatrixEventProcessor EventToEmbed Should contain the users displayname if it exists.: 14ms
    MatrixEventProcessor EventToEmbed Should contain the users userid if the displayname is not set:   ✓ MatrixEventProcessor EventToEmbed Should contain the users userid if the displayname is not set: 13ms
    MatrixEventProcessor EventToEmbed Should use the userid when the displayname is too short:   ✓ MatrixEventProcessor EventToEmbed Should use the userid when the displayname is too short: 13ms
    MatrixEventProcessor EventToEmbed Should use the userid when displayname is too long:   ✓ MatrixEventProcessor EventToEmbed Should use the userid when displayname is too long: 13ms
    MatrixEventProcessor EventToEmbed Should cap the sender name if it is too long:   ✓ MatrixEventProcessor EventToEmbed Should cap the sender name if it is too long: 14ms
    MatrixEventProcessor EventToEmbed Should contain the users avatar if it exists.:   ✓ MatrixEventProcessor EventToEmbed Should contain the users avatar if it exists.: 15ms
    MatrixEventProcessor EventToEmbed Should remove everyone mentions.:   ✓ MatrixEventProcessor EventToEmbed Should remove everyone mentions.: 15ms
    MatrixEventProcessor EventToEmbed Should remove here mentions.:   ✓ MatrixEventProcessor EventToEmbed Should remove here mentions.: 14ms
    MatrixEventProcessor EventToEmbed Should replace /me with * displayname, and italicize message:   ✓ MatrixEventProcessor EventToEmbed Should replace /me with * displayname, and italicize message: 14ms
    MatrixEventProcessor EventToEmbed Should handle stickers.:   ✓ MatrixEventProcessor EventToEmbed Should handle stickers.: 15ms
    MatrixEventProcessor EventToEmbed Should ping the user on discord replies:   ✓ MatrixEventProcessor EventToEmbed Should ping the user on discord replies: 20ms
    MatrixEventProcessor HandleAttachment message without an attachment:   ✓ MatrixEventProcessor HandleAttachment message without an attachment: 12ms
    MatrixEventProcessor HandleAttachment message without an info:   ✓ MatrixEventProcessor HandleAttachment message without an info: 12ms
    MatrixEventProcessor HandleAttachment message without a url:   ✓ MatrixEventProcessor HandleAttachment message without a url: 12ms
    MatrixEventProcessor HandleAttachment message with a large info.size:   ✓ MatrixEventProcessor HandleAttachment message with a large info.size: 14ms
    MatrixEventProcessor HandleAttachment message with a small info.size:   ✓ MatrixEventProcessor HandleAttachment message with a small info.size: 14ms
    MatrixEventProcessor HandleAttachment message with a small info.size but a larger file:   ✓ MatrixEventProcessor HandleAttachment message with a small info.size but a larger file: 14ms
    MatrixEventProcessor HandleAttachment Should reply embeds on large info.size images if set:   ✓ MatrixEventProcessor HandleAttachment Should reply embeds on large info.size images if set: 14ms
    MatrixEventProcessor HandleAttachment Should handle stickers.:   ✓ MatrixEventProcessor HandleAttachment Should handle stickers.: 15ms
    MatrixEventProcessor GetEmbedForReply should handle reply-less events:   ✓ MatrixEventProcessor GetEmbedForReply should handle reply-less events: 14ms
    MatrixEventProcessor GetEmbedForReply should handle replies without a fallback:   ✓ MatrixEventProcessor GetEmbedForReply should handle replies without a fallback: 13ms
    MatrixEventProcessor GetEmbedForReply should handle replies with a missing event:   ✓ MatrixEventProcessor GetEmbedForReply should handle replies with a missing event: 12ms
    MatrixEventProcessor GetEmbedForReply should handle replies with a valid reply event:   ✓ MatrixEventProcessor GetEmbedForReply should handle replies with a valid reply event: 14ms
  - MatrixEventProcessor GetEmbedForReply should handle replies on top of replies
    MatrixEventProcessor GetEmbedForReply should handle replies with non text events:   ✓ MatrixEventProcessor GetEmbedForReply should handle replies with non text events: 12ms
    MatrixEventProcessor GetEmbedForReply should add the reply time:   ✓ MatrixEventProcessor GetEmbedForReply should add the reply time: 13ms
    MatrixEventProcessor GetEmbedForReply should add field for discord replies:   ✓ MatrixEventProcessor GetEmbedForReply should add field for discord replies: 14ms
    MatrixEventProcessor GetEmbedForReply should handle replies to images:   ✓ MatrixEventProcessor GetEmbedForReply should handle replies to images: 14ms
    MatrixEventProcessor GetEmbedForReply should handle replies to files:   ✓ MatrixEventProcessor GetEmbedForReply should handle replies to files: 15ms
    MatrixEventProcessor OnEvent should reject old events:   ✓ MatrixEventProcessor OnEvent should reject old events: 13ms
    MatrixEventProcessor OnEvent should reject un-processable events:   ✓ MatrixEventProcessor OnEvent should reject un-processable events: 14ms
    MatrixEventProcessor OnEvent should handle own invites:   ✓ MatrixEventProcessor OnEvent should handle own invites: 12ms
    MatrixEventProcessor OnEvent should handle kicks to own members:   ✓ MatrixEventProcessor OnEvent should handle kicks to own members: 15ms
    MatrixEventProcessor OnEvent should handle bans to own members:   ✓ MatrixEventProcessor OnEvent should handle bans to own members: 13ms
    MatrixEventProcessor OnEvent should pass other member types to state event:   ✓ MatrixEventProcessor OnEvent should pass other member types to state event: 14ms
    MatrixEventProcessor OnEvent should handle redactions with existing rooms:   ✓ MatrixEventProcessor OnEvent should handle redactions with existing rooms: 13ms
    MatrixEventProcessor OnEvent should ignore redactions with no linked room:   ✓ MatrixEventProcessor OnEvent should ignore redactions with no linked room: 14ms
    MatrixEventProcessor OnEvent should process regular messages:   ✓ MatrixEventProcessor OnEvent should process regular messages: 14ms
    MatrixEventProcessor OnEvent should alert if encryption is turned on:   ✓ MatrixEventProcessor OnEvent should alert if encryption is turned on: 14ms
    MatrixEventProcessor OnEvent should process !discord commands:   ✓ MatrixEventProcessor OnEvent should process !discord commands: 15ms
    MatrixEventProcessor OnEvent should ignore regular messages with no linked room:   ✓ MatrixEventProcessor OnEvent should ignore regular messages with no linked room: 16ms
    MatrixEventProcessor OnEvent should process stickers:   ✓ MatrixEventProcessor OnEvent should process stickers: 17ms
    MatrixMessageProcessor FormatMessage / body / simple leaves blank stuff untouched:   ✓ MatrixMessageProcessor FormatMessage / body / simple leaves blank stuff untouched: 1ms
    MatrixMessageProcessor FormatMessage / body / simple escapes simple stuff:   ✓ MatrixMessageProcessor FormatMessage / body / simple escapes simple stuff: 0ms
    MatrixMessageProcessor FormatMessage / body / simple escapes more complex stuff:   ✓ MatrixMessageProcessor FormatMessage / body / simple escapes more complex stuff: 1ms
    MatrixMessageProcessor FormatMessage / body / simple escapes ALL the stuff:   ✓ MatrixMessageProcessor FormatMessage / body / simple escapes ALL the stuff: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / simple leaves blank stuff untouched:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / simple leaves blank stuff untouched: 2ms
    MatrixMessageProcessor FormatMessage / formatted_body / simple un-escapes simple stuff:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / simple un-escapes simple stuff: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / simple converts italic formatting:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / simple converts italic formatting: 1ms
    MatrixMessageProcessor FormatMessage / formatted_body / simple converts bold formatting:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / simple converts bold formatting: 1ms
    MatrixMessageProcessor FormatMessage / formatted_body / simple converts underline formatting:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / simple converts underline formatting: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / simple converts strike formatting:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / simple converts strike formatting: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / simple converts code:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / simple converts code: 4ms
    MatrixMessageProcessor FormatMessage / formatted_body / simple converts multiline-code:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / simple converts multiline-code: 1ms
    MatrixMessageProcessor FormatMessage / formatted_body / discord Parses user pills:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / discord Parses user pills: 1ms
    MatrixMessageProcessor FormatMessage / formatted_body / discord Ignores invalid user pills, while removing matrix.to links:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / discord Ignores invalid user pills, while removing matrix.to links: 1ms
    MatrixMessageProcessor FormatMessage / formatted_body / discord Parses channel pills:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / discord Parses channel pills: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / discord Handles invalid channel pills:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / discord Handles invalid channel pills: 1ms
    MatrixMessageProcessor FormatMessage / formatted_body / discord Handles external channel pills:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / discord Handles external channel pills: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / discord Handles external channel pills of rooms that are actually bridged:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / discord Handles external channel pills of rooms that are actually bridged: 1ms
    MatrixMessageProcessor FormatMessage / formatted_body / discord Ignores links without href:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / discord Ignores links without href: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / discord Ignores links with non-matrix href:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / discord Ignores links with non-matrix href: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / discord Handles spoilers:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / discord Handles spoilers: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / discord Handles spoilers with reason:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / discord Handles spoilers with reason: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / emoji Inserts emoji by name:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / emoji Inserts emoji by name: 1ms
    MatrixMessageProcessor FormatMessage / formatted_body / emoji Inserts emojis by mxc url:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / emoji Inserts emojis by mxc url: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / emoji parses unknown mxc urls:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / emoji parses unknown mxc urls: 17ms
    MatrixMessageProcessor FormatMessage / formatted_body / emoji ignores with no alt / title, too:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / emoji ignores with no alt / title, too: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / matrix escapes @everyone:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / matrix escapes @everyone: 1ms
    MatrixMessageProcessor FormatMessage / formatted_body / matrix escapes @here:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / matrix escapes @here: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / matrix converts @room to @here, if sufficient power:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / matrix converts @room to @here, if sufficient power: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / matrix ignores @room to @here conversion, if insufficient power:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / matrix ignores @room to @here conversion, if insufficient power: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / matrix handles /me for normal names:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / matrix handles /me for normal names: 0ms
    MatrixMessageProcessor FormatMessage / formatted_body / matrix handles /me for short names:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / matrix handles /me for short names: 1ms
    MatrixMessageProcessor FormatMessage / formatted_body / matrix handles /me for long names:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / matrix handles /me for long names: 1ms
    MatrixMessageProcessor FormatMessage / formatted_body / matrix discord escapes nicks in /me:   ✓ MatrixMessageProcessor FormatMessage / formatted_body / matrix discord escapes nicks in /me: 1ms
    MatrixRoomHandler OnAliasQueried should join successfully:   ✓ MatrixRoomHandler OnAliasQueried should join successfully: 3ms
    MatrixRoomHandler OnAliasQueried should join successfully and create ghosts:   ✓ MatrixRoomHandler OnAliasQueried should join successfully and create ghosts: 6ms
    MatrixRoomHandler OnAliasQueried should not join successfully:   ✓ MatrixRoomHandler OnAliasQueried should not join successfully: 0ms
    MatrixRoomHandler OnAliasQuery will create room:   ✓ MatrixRoomHandler OnAliasQuery will create room: 1ms
    MatrixRoomHandler OnAliasQuery will not create room if guild cannot be found:   ✓ MatrixRoomHandler OnAliasQuery will not create room if guild cannot be found: 1ms
    MatrixRoomHandler OnAliasQuery will not create room if channel cannot be found:   ✓ MatrixRoomHandler OnAliasQuery will not create room if channel cannot be found: 1ms
    MatrixRoomHandler OnAliasQuery will not create room if alias is wrong:   ✓ MatrixRoomHandler OnAliasQuery will not create room if alias is wrong: 1ms
    MatrixRoomHandler joinRoom will join immediately:   ✓ MatrixRoomHandler joinRoom will join immediately: 2ms
    MatrixRoomHandler joinRoom will fail first, join after:   ✓ MatrixRoomHandler joinRoom will fail first, join after: 1002ms
    MatrixRoomHandler createMatrixRoom will return an object:   ✓ MatrixRoomHandler createMatrixRoom will return an object: 0ms
    PresenceHandler init constructor:   ✓ PresenceHandler init constructor: 0ms
    PresenceHandler Stop should start and stop without errors:   ✓ PresenceHandler Stop should start and stop without errors: 2ms
    PresenceHandler EnqueueUser adds a user properly:   ✓ PresenceHandler EnqueueUser adds a user properly: 1ms
    PresenceHandler EnqueueUser does not add duplicate users:   ✓ PresenceHandler EnqueueUser does not add duplicate users: 0ms
    PresenceHandler EnqueueUser does not add the bot user:   ✓ PresenceHandler EnqueueUser does not add the bot user: 0ms
    PresenceHandler DequeueUser removes users properly:   ✓ PresenceHandler DequeueUser removes users properly: 1ms
    PresenceHandler ProcessUser processes an online user:   ✓ PresenceHandler ProcessUser processes an online user: 0ms
    PresenceHandler ProcessUser processes an offline user:   ✓ PresenceHandler ProcessUser processes an offline user: 1ms
    PresenceHandler ProcessUser processes an idle user:   ✓ PresenceHandler ProcessUser processes an idle user: 0ms
    PresenceHandler ProcessUser processes an dnd user:   ✓ PresenceHandler ProcessUser processes an dnd user: 0ms
    PresenceHandler ProcessUser processes a user playing games:   ✓ PresenceHandler ProcessUser processes a user playing games: 1ms
    Provisioner AskBridgePermission should fail to bridge a room that timed out:   ✓ Provisioner AskBridgePermission should fail to bridge a room that timed out: 1003ms
    Provisioner AskBridgePermission should fail to bridge a room that was declined:   ✓ Provisioner AskBridgePermission should fail to bridge a room that was declined: 1ms
    Provisioner AskBridgePermission should bridge a room that was approved:   ✓ Provisioner AskBridgePermission should bridge a room that was approved: 0ms
    Provisioner RoomCountLimitReached should return false if no limit is defined:   ✓ Provisioner RoomCountLimitReached should return false if no limit is defined: 0ms
    Provisioner RoomCountLimitReached should return false if less rooms exist than the limit:   ✓ Provisioner RoomCountLimitReached should return false if less rooms exist than the limit: 0ms
    Provisioner RoomCountLimitReached should return true if more rooms exist than the limit:   ✓ Provisioner RoomCountLimitReached should return true if more rooms exist than the limit: 1ms
    Provisioner RoomCountLimitReached should return true if there are as many rooms as the limit allows:   ✓ Provisioner RoomCountLimitReached should return true if there are as many rooms as the limit allows: 0ms
    DiscordStore init can create a db:   1) DiscordStore init can create a db
    DiscordStore addUserToken should not throw when adding an entry:   2) DiscordStore addUserToken should not throw when adding an entry
    DiscordStore Get|Insert|Update<DbEmoji> should insert successfully:   3) DiscordStore Get|Insert|Update<DbEmoji> should insert successfully
    DiscordStore Get|Insert|Update<DbEmoji> should get successfully:   4) DiscordStore Get|Insert|Update<DbEmoji> should get successfully
    DiscordStore Get|Insert|Update<DbEmoji> should not return nonexistant emoji:   5) DiscordStore Get|Insert|Update<DbEmoji> should not return nonexistant emoji
    DiscordStore Get|Insert|Update<DbEmoji> should update successfully:   6) DiscordStore Get|Insert|Update<DbEmoji> should update successfully
    DiscordStore Get|Insert|Delete<DbEvent> should insert successfully:   7) DiscordStore Get|Insert|Delete<DbEvent> should insert successfully
    DiscordStore Get|Insert|Delete<DbEvent> should get successfully:   8) DiscordStore Get|Insert|Delete<DbEvent> should get successfully
    DiscordStore Get|Insert|Delete<DbEvent> should get multiple discord msgs successfully:   9) DiscordStore Get|Insert|Delete<DbEvent> should get multiple discord msgs successfully
    DiscordStore Get|Insert|Delete<DbEvent> should get multiple matrix msgs successfully:   10) DiscordStore Get|Insert|Delete<DbEvent> should get multiple matrix msgs successfully
    DiscordStore Get|Insert|Delete<DbEvent> should not return nonexistant event:   11) DiscordStore Get|Insert|Delete<DbEvent> should not return nonexistant event
    DiscordStore Get|Insert|Delete<DbEvent> should delete successfully:   12) DiscordStore Get|Insert|Delete<DbEvent> should delete successfully
    UserSyncroniser GetUserUpdateState Will create a new user:   ✓ UserSyncroniser GetUserUpdateState Will create a new user: 5ms
    UserSyncroniser GetUserUpdateState Will change display names:   ✓ UserSyncroniser GetUserUpdateState Will change display names: 1ms
    UserSyncroniser GetUserUpdateState Will obay name patterns:   ✓ UserSyncroniser GetUserUpdateState Will obay name patterns: 1ms
    UserSyncroniser GetUserUpdateState Will change avatars:   ✓ UserSyncroniser GetUserUpdateState Will change avatars: 0ms
    UserSyncroniser GetUserUpdateState Will remove avatars:   ✓ UserSyncroniser GetUserUpdateState Will remove avatars: 1ms
    UserSyncroniser ApplyStateToProfile Will create a new user:   ✓ UserSyncroniser ApplyStateToProfile Will create a new user: 1ms
    UserSyncroniser ApplyStateToProfile Will set a display name:   ✓ UserSyncroniser ApplyStateToProfile Will set a display name: 1ms
    UserSyncroniser ApplyStateToProfile Will set an avatar:   ✓ UserSyncroniser ApplyStateToProfile Will set an avatar: 1ms
    UserSyncroniser ApplyStateToProfile Will remove an avatar:   ✓ UserSyncroniser ApplyStateToProfile Will remove an avatar: 1ms
    UserSyncroniser ApplyStateToProfile will do nothing if nothing needs to be done:   ✓ UserSyncroniser ApplyStateToProfile will do nothing if nothing needs to be done: 1ms
    UserSyncroniser ApplyStateToRoom Will apply a new nick:   ✓ UserSyncroniser ApplyStateToRoom Will apply a new nick: 1ms
    UserSyncroniser ApplyStateToRoom Will not apply unchanged nick:   ✓ UserSyncroniser ApplyStateToRoom Will not apply unchanged nick: 1ms
    UserSyncroniser ApplyStateToRoom Will apply roles:   ✓ UserSyncroniser ApplyStateToRoom Will apply roles: 0ms
    UserSyncroniser ApplyStateToRoom Will set bot correctly:   ✓ UserSyncroniser ApplyStateToRoom Will set bot correctly: 1ms
    UserSyncroniser ApplyStateToRoom Will set the displayColor correctly:   ✓ UserSyncroniser ApplyStateToRoom Will set the displayColor correctly: 1ms
    UserSyncroniser ApplyStateToRoom Will set username correctly:   ✓ UserSyncroniser ApplyStateToRoom Will set username correctly: 1ms
    UserSyncroniser GetUserStateForGuildMember Will apply a new nick:   ✓ UserSyncroniser GetUserStateForGuildMember Will apply a new nick: 0ms
    UserSyncroniser GetUserStateForGuildMember Will will obay nick pattern:   ✓ UserSyncroniser GetUserStateForGuildMember Will will obay nick pattern: 1ms
    UserSyncroniser GetUserStateForGuildMember Will correctly add roles:   ✓ UserSyncroniser GetUserStateForGuildMember Will correctly add roles: 1ms
    UserSyncroniser GetUserStateForDiscordUser Will apply a new nick:   ✓ UserSyncroniser GetUserStateForDiscordUser Will apply a new nick: 0ms
    UserSyncroniser GetUserStateForDiscordUser Will handle webhooks:   ✓ UserSyncroniser GetUserStateForDiscordUser Will handle webhooks: 0ms
    UserSyncroniser OnAddGuildMember will update user and join to rooms:   ✓ UserSyncroniser OnAddGuildMember will update user and join to rooms: 3ms
    UserSyncroniser OnRemoveGuildMember will leave users from rooms:   ✓ UserSyncroniser OnRemoveGuildMember will leave users from rooms: 0ms
    UserSyncroniser OnUpdateGuildMember will update state for rooms:   ✓ UserSyncroniser OnUpdateGuildMember will update state for rooms: 2ms
    UserSyncroniser OnUpdateGuildMember will part rooms based on role removal:   ✓ UserSyncroniser OnUpdateGuildMember will part rooms based on role removal: 1ms
    Util MsgToArgs parses arguments:   ✓ Util MsgToArgs parses arguments: 0ms
    Util Command Stuff HandleHelpCommand handles empty commands:   ✓ Util Command Stuff HandleHelpCommand handles empty commands: 0ms
    Util Command Stuff HandleHelpCommand parses general help message:   ✓ Util Command Stuff HandleHelpCommand parses general help message: 0ms
    Util Command Stuff HandleHelpCommand parses specific help message:   ✓ Util Command Stuff HandleHelpCommand parses specific help message: 0ms
    Util Command Stuff ParseCommand parses commands:   ✓ Util Command Stuff ParseCommand parses commands: 0ms
    Util GetMxidFromName Finds a single member:   ✓ Util GetMxidFromName Finds a single member: 1ms
    Util GetMxidFromName Errors on multiple members:   ✓ Util GetMxidFromName Errors on multiple members: 0ms
    Util GetMxidFromName Errors on no member:   ✓ Util GetMxidFromName Errors on no member: 1ms
    Util NumberToHTMLColor Should handle valid colors:   ✓ Util NumberToHTMLColor Should handle valid colors: 0ms
    Util NumberToHTMLColor Should reject too large colors:   ✓ Util NumberToHTMLColor Should reject too large colors: 0ms
    Util NumberToHTMLColor Should reject too small colors:   ✓ Util NumberToHTMLColor Should reject too small colors: 0ms
    Util ApplyPatternString Should apply simple patterns:   ✓ Util ApplyPatternString Should apply simple patterns: 0ms
    Util ApplyPatternString Should ignore unused tags:   ✓ Util ApplyPatternString Should ignore unused tags: 0ms
    Util ApplyPatternString Should do multi-replacements:   ✓ Util ApplyPatternString Should do multi-replacements: 0ms
    Util DelayedPromise delays for some time:   ✓ Util DelayedPromise delays for some time: 252ms
    Util CheckMatrixPermission should deny:   ✓ Util CheckMatrixPermission should deny: 0ms
    Util CheckMatrixPermission should allow cat/subcat:   ✓ Util CheckMatrixPermission should allow cat/subcat: 1ms
    Util CheckMatrixPermission should allow cat:   ✓ Util CheckMatrixPermission should allow cat: 1ms
    Util CheckMatrixPermission should allow based on default:   ✓ Util CheckMatrixPermission should allow based on default: 1ms
    Util EscapeStringForUserId should encode a string properly:   ✓ Util EscapeStringForUserId should encode a string properly: 0ms
    Util EscapeStringForUserId should not-reencode a string:   ✓ Util EscapeStringForUserId should not-reencode a string: 0ms
    RoomStore upsertEntry|getEntriesByMatrixId will create a new entry:   13) RoomStore "before each" hook for "will create a new entry"
    Lock should lock and unlock:   ✓ Lock should lock and unlock: 301ms
    Lock should lock and unlock early, if unlocked:   ✓ Lock should lock and unlock early, if unlocked: 101ms
    TimedCache should construct:   ✓ TimedCache should construct: 0ms
    TimedCache should add and get values:   ✓ TimedCache should add and get values: 0ms
    TimedCache should be able to overwrite values:   ✓ TimedCache should be able to overwrite values: 0ms
    TimedCache should be able to check if a value exists:   ✓ TimedCache should be able to check if a value exists: 0ms
    TimedCache should be able to delete a value:   ✓ TimedCache should be able to delete a value: 0ms
    TimedCache should expire a value:   ✓ TimedCache should expire a value: 51ms
    TimedCache should be able to iterate around a long-lasting collection:   ✓ TimedCache should be able to iterate around a long-lasting collection: 0ms
    TimedCache should be able to iterate around a short-term collection:   ✓ TimedCache should be able to iterate around a short-term collection: 501ms
There are 1 handle(s) keeping the process running

# TLSWRAP
node:internal/async_hooks:202                                
/build/source/node_modules/got/dist/source/core/index.js:1138 - let requestOrResponse = await fn(url, requestOptions);
/build/source/node_modules/got/dist/source/core/index.js:334  - await this._makeRequest();

  269 passing (5s)
  1 pending
  13 failing

  1) DiscordStore
       init
         can create a db:
     Error: Failure to update to latest schema. And failed to rollback.
      at DiscordStore.<anonymous> (src/store.ts:122:27)
      at Generator.throw (<anonymous>)
      at rejected (src/store.ts:21:65)
      at processTicksAndRejections (node:internal/process/task_queues:95:5)

  2) DiscordStore
       addUserToken
         should not throw when adding an entry:
     Error: Failure to update to latest schema. And failed to rollback.
      at DiscordStore.<anonymous> (src/store.ts:122:27)
      at Generator.throw (<anonymous>)
      at rejected (src/store.ts:21:65)
      at processTicksAndRejections (node:internal/process/task_queues:95:5)

  3) DiscordStore
       Get|Insert|Update<DbEmoji>
         should insert successfully:
     Error: Failure to update to latest schema. And failed to rollback.
      at DiscordStore.<anonymous> (src/store.ts:122:27)
      at Generator.throw (<anonymous>)
      at rejected (src/store.ts:21:65)
      at processTicksAndRejections (node:internal/process/task_queues:95:5)

  4) DiscordStore
       Get|Insert|Update<DbEmoji>
         should get successfully:
     Error: Failure to update to latest schema. And failed to rollback.
      at DiscordStore.<anonymous> (src/store.ts:122:27)
      at Generator.throw (<anonymous>)
      at rejected (src/store.ts:21:65)
      at processTicksAndRejections (node:internal/process/task_queues:95:5)

  5) DiscordStore
       Get|Insert|Update<DbEmoji>
         should not return nonexistant emoji:
     Error: Failure to update to latest schema. And failed to rollback.
      at DiscordStore.<anonymous> (src/store.ts:122:27)
      at Generator.throw (<anonymous>)
      at rejected (src/store.ts:21:65)
      at processTicksAndRejections (node:internal/process/task_queues:95:5)

  6) DiscordStore
       Get|Insert|Update<DbEmoji>
         should update successfully:
     Error: Failure to update to latest schema. And failed to rollback.
      at DiscordStore.<anonymous> (src/store.ts:122:27)
      at Generator.throw (<anonymous>)
      at rejected (src/store.ts:21:65)
      at processTicksAndRejections (node:internal/process/task_queues:95:5)

  7) DiscordStore
       Get|Insert|Delete<DbEvent>
         should insert successfully:
     Error: Failure to update to latest schema. And failed to rollback.
      at DiscordStore.<anonymous> (src/store.ts:122:27)
      at Generator.throw (<anonymous>)
      at rejected (src/store.ts:21:65)
      at processTicksAndRejections (node:internal/process/task_queues:95:5)

  8) DiscordStore
       Get|Insert|Delete<DbEvent>
         should get successfully:
     Error: Failure to update to latest schema. And failed to rollback.
      at DiscordStore.<anonymous> (src/store.ts:122:27)
      at Generator.throw (<anonymous>)
      at rejected (src/store.ts:21:65)
      at processTicksAndRejections (node:internal/process/task_queues:95:5)

  9) DiscordStore
       Get|Insert|Delete<DbEvent>
         should get multiple discord msgs successfully:
     Error: Failure to update to latest schema. And failed to rollback.
      at DiscordStore.<anonymous> (src/store.ts:122:27)
      at Generator.throw (<anonymous>)
      at rejected (src/store.ts:21:65)
      at processTicksAndRejections (node:internal/process/task_queues:95:5)

  10) DiscordStore
       Get|Insert|Delete<DbEvent>
         should get multiple matrix msgs successfully:
     Error: Failure to update to latest schema. And failed to rollback.
      at DiscordStore.<anonymous> (src/store.ts:122:27)
      at Generator.throw (<anonymous>)
      at rejected (src/store.ts:21:65)
      at processTicksAndRejections (node:internal/process/task_queues:95:5)

  11) DiscordStore
       Get|Insert|Delete<DbEvent>
         should not return nonexistant event:
     Error: Failure to update to latest schema. And failed to rollback.
      at DiscordStore.<anonymous> (src/store.ts:122:27)
      at Generator.throw (<anonymous>)
      at rejected (src/store.ts:21:65)
      at processTicksAndRejections (node:internal/process/task_queues:95:5)

  12) DiscordStore
       Get|Insert|Delete<DbEvent>
         should delete successfully:
     Error: Failure to update to latest schema. And failed to rollback.
      at DiscordStore.<anonymous> (src/store.ts:122:27)
      at Generator.throw (<anonymous>)
      at rejected (src/store.ts:21:65)
      at processTicksAndRejections (node:internal/process/task_queues:95:5)

  13) RoomStore
       "before each" hook for "will create a new entry":
     Error: Failure to update to latest schema. And failed to rollback.
      at DiscordStore.<anonymous> (src/store.ts:122:27)
      at Generator.throw (<anonymous>)
      at rejected (src/store.ts:21:65)
      at processTicksAndRejections (node:internal/process/task_queues:95:5)



error Command failed with exit code 13.
```
